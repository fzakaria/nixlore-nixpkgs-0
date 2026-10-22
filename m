From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reapply "nixos/wrappers: enforce target executable is ELF"
Date: Thu, 22 Oct 2026 15:26:01 +0000
Message-ID: <570085.c6344493850@nixpkgs.nixlore.dev>
In-Reply-To: <570085@nixpkgs.nixlore.dev>
References: <570085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570085#issuecomment-6344493850
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More specifically, the kernel has a `AT_SECURE` field in the auxiliary vector "if this executable should be treated securely" (see `man 3 getauxval`). Dynamic loaders (such as `ld.so`) are supposed to respect that value and throw away dangerous (to the loader) env vars. `AT_SECURE` gets set when a binary gains capabilities (cap wrappers), or when effective uid/gid is different from real uid/gid (suid/sgid wrappers). Environment variables used *outside* the `ld.so` loader are entirely unaffected, and don't get cleaned/ignored. And while we expect to have one loader on nixos (gnu ld) executing ELFs, the number of script languages with funky env vars is MUCH greater. Realistically, all cap/suid/sgid wrappers are evil and need to go, but we aren't there yet. Short of that, we should limit them to actually well-behaved targets. In the case of espanso (which @LunNova found and motivated this change), this meant trivial LPE from normal user to root via `$BASH_ENV`. In the case of `nix-ccache` it meant trivial LPE from nix allowed users to hijacked nix store (and thus root, and build sandbox escape) via `$PERL5LIB` while calling `ccache` (which was wrapped in a perl script). There were examples of python exploitable via `$PYTHONPATH` too. Even worse, some programs were a wrapper or not depending on configuration, e.g. with or without cuda - allowing LPE through the wrapper due to a seemingly entirely unrelated thing. This was a *GIANT* foot gun, and any single wrapper misuse now disallowed by this change should have been a CVE of NixOS imo (this is OS-level misconfiguration, not security issues of upstream packages).
