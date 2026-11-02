From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] nixos/tests/incus: re-enable user feature test
Date: Mon, 02 Nov 2026 13:12:41 +0000
Message-ID: <582228.patch.f3197c560a49@nixpkgs.nixlore.dev>
In-Reply-To: <582228@nixpkgs.nixlore.dev>
References: <582228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582228/commits/f3197c560a49bcb06e5f30ccf63b920dc09651e3
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: https://github.com/lxc/incus/issues/4297

Sourced From: https://github.com/lxc/incus/pull/4302

This reverts commit 51a0478c4ce54936db1ceeb6b63db7633fc38e4c.

(cherry picked from commit 0f5b6b81c0ebe85f85664de76682f04d924e0198)
---
 nixos/tests/incus/default.nix     |  3 +--
 pkgs/by-name/in/incus/package.nix | 12 ++++++++++++
 2 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/incus/default.nix b/nixos/tests/incus/default.nix
index c6600ca8e761..af33c6c78316 100644
--- a/nixos/tests/incus/default.nix
+++ b/nixos/tests/incus/default.nix
@@ -23,8 +23,7 @@ in
   all = incusRunTest {
     name = "all";
     appArmor = true;
-    # https://github.com/lxc/incus/issues/4297
-    # feature.user = true;
+    feature.user = true;
 
     instances = {
       c1 = {
diff --git a/pkgs/by-name/in/incus/package.nix b/pkgs/by-name/in/incus/package.nix
index 9a4fba5ce577..b6915564ee97 100644
--- a/pkgs/by-name/in/incus/package.nix
+++ b/pkgs/by-name/in/incus/package.nix
@@ -2,6 +2,18 @@ import ./generic.nix {
   hash = "sha256-JO6qZvsy3EcMYVXF3SjQljOSAEG1RlQTK+eiQIT9c1s=";
   version = "7.6.0";
   vendorHash = "sha256-3T3NXH3GVfn1K6dfObOji4GCkcYzio8yRfdV5nyOAtE=";
+  patches = fetchpatch: [
+    # client: Only probe Unix sockets when several exist
+    (fetchpatch {
+      url = "https://github.com/lxc/incus/commit/d34562e45efe62c8c31523f7c82a508d13f68219.patch";
+      hash = "sha256-HrnNuMb9vw5Na97UiZZujdHekTkUOsKnowiHyMBqp5Q=";
+    })
+    # incus-user: Serialize user setup across connections
+    (fetchpatch {
+      url = "https://github.com/lxc/incus/commit/ef9a103401c19d26a3def929c310eadfa376bfea.patch";
+      hash = "sha256-cTsf+FvG1inYfZDIZAfP61K1YJ3gmUZj5yfkyxL7D54=";
+    })
+  ];
   nixUpdateExtraArgs = [
     "--override-filename=pkgs/by-name/in/incus/package.nix"
   ];
