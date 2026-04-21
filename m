From: "jaredmontoya" <49511278+jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] passff-host: add nix-update-script
Date: Tue, 21 Apr 2026 08:42:07 +0000
Message-ID: <512024.patch.83e45e019e4c@nixpkgs.nixlore.dev>
In-Reply-To: <512024@nixpkgs.nixlore.dev>
References: <512024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512024/commits/83e45e019e4cf344c973ba23bf3497656d89f073
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/passff-host/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pa/passff-host/package.nix b/pkgs/by-name/pa/passff-host/package.nix
index ad2434234e3e..c743f9adcd3f 100644
--- a/pkgs/by-name/pa/passff-host/package.nix
+++ b/pkgs/by-name/pa/passff-host/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromCodeberg,
+  nix-update-script,
   python3,
   pass,
 }:
@@ -45,6 +46,8 @@ stdenv.mkDerivation (finalAttrs: {
     done
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Host app for the WebExtension PassFF";
     homepage = "https://codeberg.org/PassFF/passff-host";
