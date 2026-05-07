From: "LoganBarnett" <LoganBarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Obs studio darwin
Date: Thu, 07 May 2026 10:09:00 +0000
Message-ID: <498663.c4396181525@nixpkgs.nixlore.dev>
In-Reply-To: <498663@nixpkgs.nixlore.dev>
References: <498663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498663#issuecomment-4396181525
X-GitHub-Login: LoganBarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @philocalyst - first off, thanks for doing this port. I just used your branch to get OBS building on aarch64-darwin in my own config and it's been a great starting point.

Heads-up that there's a latent bug in `darwin-cmake-fixes.patch` that the darwin CI never caught because the ofborg darwin builders had both build jobs (`obs-studio on aarch64-darwin` / `x86_64-darwin`) sitting in `QUEUED` indefinitely.

The patch's hunk header counts don't match the bodies. For example the first hunk:

```
@@ -27,6 +27,8 @@ if(NOT TARGET OBS::bpm)
```

claims 8 new lines, but the body has 6 context lines + 3 additions = 9. `git apply --check` rejects it outright (`corrupt patch at line 15`); `patch -p1` errors with `malformed patch at line 14: obs-studio`. Two more hunks in the same file have the same issue (off by 2 in one case). `darwin-source-fixes.patch` is fine - `git apply --check` accepts it.

I think this came in with `176ebc26` ("broke patches into actual patch files"). Looks like the cmake fixes used to live as inline `substituteInPlace` calls and got hand-converted into a patch file with the counts miscounted. The earlier `c8dc8dc8` ("fully working on darwin") commit predates that extraction, which would explain why your local builds worked at the time but the current head doesn't.

Easiest fix: regenerate the patch from a clean source tree.

```sh
git clone --depth 1 --branch 32.1.1 https://github.com/obsproject/obs-studio.git
cd obs-studio
git apply --recount ../darwin-cmake-fixes.patch
git diff > ../darwin-cmake-fixes.patch
```

Happy to push a fixup commit if that's easier than doing it on your end.
