From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_stdenv.mkDerivation:_support_mainProgram_as_a_t?= =?utf-8?q?op=E2=80=90level_attribute?=
Date: Mon, 04 Aug 2025 05:37:20 +0000
Message-ID: <430810.c3149187441@nixpkgs.nixlore.dev>
In-Reply-To: <430810@nixpkgs.nixlore.dev>
References: <430810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430810#issuecomment-3149187441
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently found out that at some point `version` was moved out of `meta` to top level, which made sense, cuz `version` is a part of the derivation path.

Compared to that, `mainProgram` doesn't change the package's path or contents, it merely changes its behaviour with `nix run` and `lib.getExe`, akin to `meta.unfree` or some other config-dependent parameters.

Should the top-level `mainProgram` be a non-rebuildable attr, like `meta` and `passthru`? Why taking out of `meta` anyway?
