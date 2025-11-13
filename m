From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dialect: 2.5.0 -> 2.6.1
Date: Thu, 13 Nov 2025 01:20:08 +0000
Message-ID: <461107.patch.66dd6efb7a5a@nixpkgs.nixlore.dev>
In-Reply-To: <461107@nixpkgs.nixlore.dev>
References: <461107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461107/commits/66dd6efb7a5a8b5fae6959913de0a9439c13778c
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dialect/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/dialect/package.nix b/pkgs/by-name/di/dialect/package.nix
index b119fccc63be..1f39c9bca79f 100644
--- a/pkgs/by-name/di/dialect/package.nix
+++ b/pkgs/by-name/di/dialect/package.nix
@@ -16,12 +16,13 @@
   glib-networking,
   libadwaita,
   libsecret,
+  libspelling,
   nix-update-script,
 }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "dialect";
-  version = "2.5.0";
+  version = "2.6.1";
   pyproject = false; # built with meson
 
   src = fetchFromGitHub {
@@ -29,7 +30,7 @@ python3.pkgs.buildPythonApplication rec {
     repo = "dialect";
     tag = version;
     fetchSubmodules = true;
-    hash = "sha256-TWXJlzuSBy+Ij3s0KS02bh8vdXP10hQpgdz4QMTLf/Q=";
+    hash = "sha256-Gy5KlcY22ykoWUzVk6w46SLndOmEQxMCcvo1ClMq0LM=";
   };
 
   nativeBuildInputs = [
@@ -52,6 +53,7 @@ python3.pkgs.buildPythonApplication rec {
     glib-networking
     libadwaita
     libsecret
+    libspelling
   ];
 
   dependencies = with python3.pkgs; [
@@ -79,7 +81,7 @@ python3.pkgs.buildPythonApplication rec {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    homepage = "https://github.com/dialect-app/dialect";
+    homepage = "https://dialectapp.org";
     description = "Translation app for GNOME";
     teams = [ lib.teams.gnome-circle ];
     license = lib.licenses.gpl3Plus;
