From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: stage discord_voice as a writable copy so background blur works
Date: Sun, 29 Nov 2026 16:11:44 +0000
Message-ID: <535418.r6103689740@nixpkgs.nixlore.dev>
In-Reply-To: <535418@nixpkgs.nixlore.dev>
References: <535418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535418#pullrequestreview-6103689740
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both blur models opened read/write for me. I ran into a problem when `cp` failed during a refresh: the helper returned `0` and wrote the stamp anyway. I removed the file size limit and ran it again, but it skipped the copy

Repro:

```bash
stage=$(NIXPKGS_ALLOW_UNFREE=1 nix build --impure --no-link \
  --print-out-paths .#discord.stageModules)
(
  t=$(mktemp -d); trap 'rm -rf "$t"' EXIT
  export DISCORD_USER_DATA_DIR="$t/profile"
  mkdir "$t/old" "$t/new"
  echo ok > "$t/old/good"
  head -c 131072 /dev/zero > "$t/new/model"

  "$stage" "$t/old"
  (ulimit -c 0; ulimit -f 64; "$stage" "$t/new"); echo "rc=$?"
  "$stage" "$t/new"
  wc -c "$t/new/model" "$t/profile/discord/1.0.168/modules/model"
)
```

```text
rc=0
131072  …/new/model
 65536  …/profile/discord/1.0.168/modules/model
```

I also got a nested `modules/modules` directory when I ran two helpers against the same fresh profile. I tried taking the lock before the stamp check, copying into a fresh directory with `set -e`, and swapping it into place with the stamp inside. The failed copy then left the old tree intact, and the two helper run matched the source

Could we keep the store symlink as an option for `noexec` homes? I could map `discord_voice.node` executable through the symlink, but the same mapping on the copy failed with `EPERM`
