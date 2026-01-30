From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchPnpmDeps: fetcherVersion 3 hash is not consistent on github actions runners
Date: Fri, 30 Jan 2026 14:55:32 +0000
Message-ID: <484013.c3824176572@nixpkgs.nixlore.dev>
In-Reply-To: <484013@nixpkgs.nixlore.dev>
References: <484013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484013#issuecomment-3824176572
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe running `stress --io` (or run it with `--hdd`/`--hdd-bytes`?) makes it more reproducible, even locally. Using a slower IO device could also help, you can specify another nix store, for example `nix build --store /path/to/slow/io/dir .#book-metadata-api.pnpmDeps`. I may try this later on my ancient HDD that even requires a power cable and currently it's just collecting dust :D

I can try checking if there is a way to simulate slow I/O on Linux. But I did try `stress` with `--io` and `--hdd`/`--hdd-bytes` in the GHA VM yesterday without success.
Another option would be to purposely add sleeps to the pnpm code to demonstrate the race condition, but I'd prefer if it were reproducible without patching pnpm.

> What do you mean by this exactly? If I understand correctly, the pnpm commands create those directories, how can we know which directories to create in advance? If we create `aa`, `ab`, ..., `ff`, seems like it can waste a small amount of storage, and would require introducing a `fetcherVersion = 4`.

No, `pnpm` always (well, when it doesn't encounter this race condition) creates the full `aa`, .., `ff`, regardless if the directories are going to be empty or not. I think it is safe to assume all existing `pnpmHash`es in nixpkgs have the correct structure already, so we wouldn't need a new `fetcherVersion` as it would be a no-op in all existing cases.
For example, this is a possible fix on our side:

```bash
hexChars=(0 1 2 3 4 5 6 7 8 9 a b c d e f)

for subDir in files index; do
  for hex1 in "${hexChars[@]}"; do
    for hex2 in "${hexChars[@]}"; do
      mkdir -p "$storeDir/$subDir/$hex1$hex2"
    done
  done
done
```

I'll hold off creating a PR for now, given we can probably get a fix upstream instead.

> From the above error it could be a race condition, maybe thread 1 tries to `stat` a path, which results in not found, thread 2 `stat`s with not found, thread 1 `mkdir`s which is success, thread 2 `mkdir`s which fails. In this case we should probably report it to upstream.

I don't think that's the problem here, the code is designed to just blindly `mkdir`, it doesn't check if the dir already exists, just catches/ignores the error, which exits from the loop before all dirs are created.
I'll report it upstream then! A PR there shouldn't be too difficult.
