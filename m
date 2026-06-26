From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-unwrapped: Doesn't build on aarch64-darwin since June 22nd
Date: Fri, 26 Jun 2026 17:12:19 +0000
Message-ID: <535545.c4811744821@nixpkgs.nixlore.dev>
In-Reply-To: <535545@nixpkgs.nixlore.dev>
References: <535545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535545#issuecomment-4811744821
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/332248413 is probably due to a bug in Hydra GC: https://github.com/NixOS/hydra/commit/3f16b29f9dcb1b41829af6496e925d19bb0bb504

~~The other one seems to suggest that something removed virtualenv files mid-build from the build env?~~ The other one is virtualenv related but the virtualenv is symlinking to nix store python so probably the same failure class / root cause.

```
/nix/var/nix/builds/nix-61773-1587514728/mozbuild/srcdirs/firefox-152.0.2-af5fadcd0161/_virtualenvs/build/bin/python -m mozbuild.action.file_generate /nix/var/nix/builds/nix-61773-1587514728/firefox-152.0.2/toolkit/library/gen_buildid.py main buildid.cpp .deps/buildid.cpp.pp .deps/buildid.cpp.stub build/XUL.list
/nix/store/azk9ni0ks4gbvy7msvaz7j7h32zllpja-bash-5.3p9/bin/bash: line 1: /nix/var/nix/builds/nix-61773-1587514728/mozbuild/srcdirs/firefox-152.0.2-af5fadcd0161/_virtualenvs/build/bin/python: No such file or directory
make[3]: *** [backend.mk:11: .deps/buildid.cpp.stub] Error 127
```
