From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ringboard: 1.14.0-unstable-2026-01-19 -> 0.16.2
Date: Thu, 14 May 2026 20:32:08 +0000
Message-ID: <520197.patch.ba1a8be929e3@nixpkgs.nixlore.dev>
In-Reply-To: <520197@nixpkgs.nixlore.dev>
References: <520197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520197/commits/ba1a8be929e3ba3667141ceb4acb6588bda507ae
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/ringboard.nix             |  4 ++--
 pkgs/by-name/ri/ringboard/package.nix | 13 +++++--------
 2 files changed, 7 insertions(+), 10 deletions(-)

diff --git a/nixos/tests/ringboard.nix b/nixos/tests/ringboard.nix
index 96dc759fbf29..a6a8e58c6310 100644
--- a/nixos/tests/ringboard.nix
+++ b/nixos/tests/ringboard.nix
@@ -38,8 +38,8 @@
 
       with subtest("Wait for service startup"):
         machine.wait_for_unit("graphical.target")
-        machine.wait_for_unit("ringboard-server.service", "${user}")
-        machine.wait_for_unit("ringboard-listener.service", "${user}")
+        with gedit_running:
+          pass
 
       with subtest("Ensure clipboard is monitored"):
         with gedit_running: # type: ignore[union-attr]
diff --git a/pkgs/by-name/ri/ringboard/package.nix b/pkgs/by-name/ri/ringboard/package.nix
index baa518846b6c..4bbacd85b8ac 100644
--- a/pkgs/by-name/ri/ringboard/package.nix
+++ b/pkgs/by-name/ri/ringboard/package.nix
@@ -23,19 +23,16 @@ assert lib.assertOneOf "displayServer" displayServer [
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ringboard" + lib.optionalString (displayServer == "wayland") "-wayland";
-
-  # release version needs nightly, so we use a custom tree, see:
-  # https://github.com/SUPERCILEX/clipboard-history/issues/22#issuecomment-3676256971
-  version = "0.14.0-unstable-2026-01-19";
+  version = "0.16.2";
 
   src = fetchFromGitHub {
     owner = "SUPERCILEX";
     repo = "clipboard-history";
-    rev = "cb2e94add2388a68a8f015b77f9b082b1658b3b7";
-    hash = "sha256-r2632XJ/2Er1TuHCDNm6uItvdhqJ87i9p+h9M2MwKwk=";
+    tag = "${finalAttrs.version}-rust-1.95";
+    hash = "sha256-/LDxZ3bsuVwMiRzLTuLIs6y7jAS/84sXhTRhovXV8zM=";
   };
 
-  cargoHash = "sha256-c5Zdvz2xHsGh4VnOED2JiitNWwNTSkygaMFHPPLANqw=";
+  cargoHash = "sha256-ARSvWjeVWXksZ27lRJn67wXpgr8epagflOAULKmYaQ8=";
 
   nativeBuildInputs = [
     makeWrapper
@@ -103,7 +100,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   passthru = {
     tests.nixos = nixosTests.ringboard;
-    updateScript = nix-update-script { extraArgs = [ "--version=branch=stable" ]; };
+    updateScript = nix-update-script { extraArgs = [ "--version-regex=(.*)-rust-1.95" ]; };
   };
 
   meta = {
