From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fontconfig: default `useEmbeddedBitmaps` to `true` on 26.05
Date: Thu, 23 Oct 2025 18:50:27 +0000
Message-ID: <454989.patch.93788c99a628@nixpkgs.nixlore.dev>
In-Reply-To: <454989@nixpkgs.nixlore.dev>
References: <454989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454989/commits/93788c99a628153ca96e19e56111171df655e265
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2605.section.md | 2 ++
 nixos/modules/config/fonts/fontconfig.nix         | 3 ++-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index 72edc434546a..9437d3ab4fd8 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -322,6 +322,8 @@ See <https://github.com/NixOS/nixpkgs/issues/481673>.
 
 - Budgie has been updated to 10.10, please check the [upstream announcement](https://buddiesofbudgie.org/blog/budgie-10-10-released) for more details.
 
+- `fonts.fontconfig.useEmbeddedBitmaps` is now set to `true` by default.
+
 - `stestrCheckHook` was added: This test hook runs `stestr run`. You can disable tests with `disabledTests` and `disabledTestsRegex`.
 
 - `services.frp` now supports multiple instances through `services.frp.instances` to make it possible to run multiple frp clients or servers at the same time.
diff --git a/nixos/modules/config/fonts/fontconfig.nix b/nixos/modules/config/fonts/fontconfig.nix
index 419de1a89fa8..9316b739fda2 100644
--- a/nixos/modules/config/fonts/fontconfig.nix
+++ b/nixos/modules/config/fonts/fontconfig.nix
@@ -518,7 +518,8 @@ in
 
         useEmbeddedBitmaps = lib.mkOption {
           type = lib.types.bool;
-          default = false;
+          default = lib.versionAtLeast config.system.stateVersion "26.05";
+          defaultText = lib.literalExpression "lib.versionAtLeast config.system.stateVersion \"26.05\"";
           description = "Use embedded bitmaps in fonts like Calibri.";
         };
 
