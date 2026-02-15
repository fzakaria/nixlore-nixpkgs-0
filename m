From: "ahmedelgabri" <ahmedelgabri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emmylua-check: 0.19.0 -> 0.20.0
Date: Sun, 15 Feb 2026 10:12:56 +0000
Message-ID: <487863.c3904150484@nixpkgs.nixlore.dev>
In-Reply-To: <487863@nixpkgs.nixlore.dev>
References: <487863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487863#issuecomment-3904150484
X-GitHub-Login: ahmedelgabri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update broke it on `aarch64-darwin`, getting this error
```
error: Cannot build '/nix/store/c3hgjclbax6c37sdsfhwrin8ijqvhfsd-emmylua_check-0.20.0.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/w9h0kvgpw23v5x4wfvv4n1qv9j5jk590-emmylua_check-0.20.0
       Last 25 log lines:
       >     = note: see issue #85122 <https://github.com/rust-lang/rust/issues/85122> for more information
       >
       > error[E0658]: use of unstable library feature `unchecked_shifts`: niche optimization path
       >    --> /nix/var/nix/builds/nix-74252-1031822246/cargo-vendor-dir/luars-0.2.0/src/lua_vm/opcode/instruction.rs:296:27
       >     |
       > 296 |         unsafe { x & 1u32.unchecked_shl(Self::SIZE_B - 1) != 0 }
       >     |                           ^^^^^^^^^^^^^
       >     |
       >     = note: see issue #85122 <https://github.com/rust-lang/rust/issues/85122> for more information
       >
       > error[E0658]: use of unstable library feature `unchecked_shifts`: niche optimization path
       >    --> /nix/var/nix/builds/nix-74252-1031822246/cargo-vendor-dir/luars-0.2.0/src/lua_vm/opcode/instruction.rs:301:28
       >     |
       > 301 |         unsafe { x & !1u32.unchecked_shl(Self::SIZE_B - 1) }
       >     |                            ^^^^^^^^^^^^^
       >     |
       >     = note: see issue #85122 <https://github.com/rust-lang/rust/issues/85122> for more information
       >
       >    Compiling dirs v6.0.0
       >    Compiling emmylua_diagnostic_macro v0.5.0 (/nix/var/nix/builds/nix-74252-1031822246/chzljfa0wc38rh8viv80bxy3h0vbllb3-source/crates/emmylua_diagnostic_macro)
       >    Compiling schema_to_emmylua v0.1.0 (/nix/var/nix/builds/nix-74252-1031822246/chzljfa0wc38rh8viv80bxy3h0vbllb3-source/crates/schema_to_emmylua)
       >    Compiling itertools v0.14.0
       > For more information about this error, try `rustc --explain E0658`.
       > error: could not compile `luars` (lib) due to 28 previous errors
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run:
         nix log /nix/store/c3hgjclbax6c37sdsfhwrin8ijqvhfsd-emmylua_check-0.20.0.drv
error: Cannot build '/nix/store/n9ls0rlccblzzx6n97cqpa4377adnlxg-user-environment.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/6snyzj22ggqh6575i7a0igc50cl0zxji-user-environment
error: Cannot build '/nix/store/4zc46zidni17j8950lpcc2iy67lv96ri-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/cpz1kkz56bylrfdy5s4wijh796qzlydr-etc
error: Cannot build '/nix/store/2wm3r0mpzrhvzcsg2d53k0kf10ydki93-darwin-system-26.05.6c5a562.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ai70qshcxmala28i4wpzhhzwj955sbjr-darwin-system-26.05.6c5a562
```
