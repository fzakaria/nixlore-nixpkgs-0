From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages.clang-tools: use bash for wrapper
Date: Thu, 17 Sep 2026 19:41:20 +0000
Message-ID: <563394.c5720181623@nixpkgs.nixlore.dev>
In-Reply-To: <563394@nixpkgs.nixlore.dev>
References: <563394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563394#issuecomment-5720181623
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this PR the script does not get patched, which makes the script use its unpatched `/bin/sh` shebang, which causes errors because the script uses bashisms. It also violates purity by pointing to a path outside the nix store. This is a regression (mea culpa) caused by enabling `strictDeps`, after which `patchShebangs` (indeed automagically invoked via `patchShebangsAuto`) looks at `HOST_PATH` for rather than `PATH` for possible substitutions (where bash is implicitly added to the `PATH` always by stdenv). stdenv populates `HOST_PATH` from `buildInputs`, so if we add `bashNonInteractive` there, the shebang will again be patched.

To be precise, it gets patched to `/nix/store/.../sh`, which sounds like we still have a problem with the bashisms, but in the `bash` package in nixpkgs, `sh` is actually a symlink to `bash`, so at this point things work correctly and we no longer violate purity.

However, it's still morally wrong to suggest that the script is a `sh` rather than a `bash` script, so changing the shebang to bash explicitly is a separate improvement (which does not fix a regression).
