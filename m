From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ERR_PNPM_NO_OFFLINE_TARBALL for various PNPM packages
Date: Mon, 28 Jul 2025 23:25:19 +0000
Message-ID: <426636.c3130115515@nixpkgs.nixlore.dev>
In-Reply-To: <426636@nixpkgs.nixlore.dev>
References: <426636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426636#issuecomment-3130115515
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So do we even need to patch things in the pnpm hook? I guess it is useful if some build command or similar relies on the patched binaries. But in the final artifact it will be patched by another hook.

I think so, it's similarly patched in `npmConfigHook`, and some packages use binaries from `node_modules` in the `buildPhase`, so it's not enough to patch them in the `fixupPhase`.

> These two paths are pointing to the same file while one being symlink, I think this plays into the issue as well.

Hmm that could be it, can you try resolving all the symlinks before `ERR_PNPM_NO_OFFLINE_TARBALL` would happen? By that I mean delete the symlinks and copy what they pointed to, but there's probably a simpler way to do that.

Some tips for further debugging how does `patchShebang` corrupt it:
- before running the command that would result in `ERR_PNPM_NO_OFFLINE_TARBALL`, do something like `mv * $out; exit 0` to early return all the files it has produced so far
- repeat that, but without doing `patchShebangs` or revert the broken `patch-shebangs.sh` commit and then do that
- now you have 2 similar closures, run `diffoscope` on them to find out what has exactly changed

You can also do `nativeBuildInputs = [ breakpointHook ];` which will give you a shell when the build fails, and you can inspect all the files easier.
