From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_stdenv.mkDerivation:_support_mainProgram_as_a_t?= =?utf-8?q?op=E2=80=90level_attribute?=
Date: Mon, 04 Aug 2025 17:05:21 +0000
Message-ID: <430810.c3151613988@nixpkgs.nixlore.dev>
In-Reply-To: <430810@nixpkgs.nixlore.dev>
References: <430810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430810#issuecomment-3151613988
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Compared to that, `mainProgram` doesn't change the package's path or contents, it merely changes its behaviour with `nix run` and `lib.getExe`, akin to `meta.unfree` or some other config-dependent parameters.
> 
> Should the top-level `mainProgram` be a non-rebuildable attr, like `meta` and `passthru`? Why taking out of `meta` anyway?

Per the linked discussion, it *does* actually cause rebuilds now, and we probably want it to (because e.g. it’s the sensible default for `versionCheckHook`). And since `lib.getExe` affects the hashes of other derivations, it was already somewhat bending the “rules” of `meta` beforehand.
