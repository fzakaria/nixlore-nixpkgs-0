From: "pinage404" <pinage404@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] masklint: wrap with shell, python and ruby ; make it optional
Date: Sun, 30 Nov 2025 03:08:50 +0000
Message-ID: <466465.patch.c1eb402afdf0@nixpkgs.nixlore.dev>
In-Reply-To: <466465@nixpkgs.nixlore.dev>
References: <466465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466465/commits/c1eb402afdf0f3b2670b100e6b886bdc551dbb2a
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/masklint/package.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/by-name/ma/masklint/package.nix b/pkgs/by-name/ma/masklint/package.nix
index e865d017eb14..f3c338ec5765 100644
--- a/pkgs/by-name/ma/masklint/package.nix
+++ b/pkgs/by-name/ma/masklint/package.nix
@@ -2,8 +2,12 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  makeWrapper,
+  withShell ? true,
   shellcheck,
+  withPython ? true,
   ruff,
+  withRuby ? true,
   rubocop,
   nix-update-script,
 }:
@@ -30,6 +34,24 @@ rustPlatform.buildRustPackage {
     rubocop # ruby
   ];
 
+  nativeBuildInputs = [ makeWrapper ];
+
+  postInstall = (
+    if (withShell || withPython || withRuby) then
+      ''
+        wrapProgram $out/bin/masklint \
+          --prefix PATH : ${
+            lib.makeBinPath (
+              (lib.optional withShell shellcheck)
+              ++ (lib.optional withPython ruff)
+              ++ (lib.optional withRuby rubocop)
+            )
+          }
+      ''
+    else
+      ""
+  );
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
