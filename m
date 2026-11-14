From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] unrar-free: add dev output and changelog, modernize
Date: Sat, 14 Nov 2026 02:04:04 +0000
Message-ID: <587933.patch.44f04f3b382f@nixpkgs.nixlore.dev>
In-Reply-To: <587933@nixpkgs.nixlore.dev>
References: <587933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587933/commits/44f04f3b382f5c97e2113aa3f73baadf4002a072
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* 0.4.0 installs a new shared library, libunrarchive, along with its header.
Move the header into a dev output to keep it out of the runtime closure.

* Also enable __structuredAttrs and strictDeps.
---
 pkgs/by-name/un/unrar-free/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/un/unrar-free/package.nix b/pkgs/by-name/un/unrar-free/package.nix
index 6ce6d592d195..7122d83f973d 100644
--- a/pkgs/by-name/un/unrar-free/package.nix
+++ b/pkgs/by-name/un/unrar-free/package.nix
@@ -13,6 +13,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "unrar-free";
   version = "0.4.0";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitLab {
     owner = "bgermann";
     repo = "unrar-free";
@@ -20,6 +23,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-XjcwKkPHptIr+hr+kzXhDUzE62gqTXquv0SzRoWBM14=";
   };
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
@@ -51,6 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
       special care has been taken to ensure it meets most user's needs.
     '';
     homepage = "https://gitlab.com/bgermann/unrar-free";
+    changelog = "https://gitlab.com/bgermann/unrar-free/-/blob/${finalAttrs.version}/ChangeLog";
     license = lib.licenses.gpl2Plus;
     mainProgram = "unrar-free";
     maintainers = with lib.maintainers; [
