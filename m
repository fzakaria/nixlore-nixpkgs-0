From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] systemdgenie: set updateScript
Date: Sat, 11 Oct 2025 18:50:00 +0000
Message-ID: <451085.patch.3981ba00d040@nixpkgs.nixlore.dev>
In-Reply-To: <451085@nixpkgs.nixlore.dev>
References: <451085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451085/commits/3981ba00d0400063c415e6ba1bfe0754e77cca14
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/system/systemdgenie/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/system/systemdgenie/default.nix b/pkgs/applications/system/systemdgenie/default.nix
index dba5e019fda3..bb4b43072d40 100644
--- a/pkgs/applications/system/systemdgenie/default.nix
+++ b/pkgs/applications/system/systemdgenie/default.nix
@@ -5,7 +5,9 @@
   fetchFromGitLab,
   kdePackages,
   pkg-config,
+  nix-update-script,
 }:
+
 stdenv.mkDerivation {
   pname = "systemdgenie";
   version = "0.99.0-unstable-2025-10-11";
@@ -34,6 +36,8 @@ stdenv.mkDerivation {
     kdePackages.kxmlgui
   ];
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
   meta = {
     description = "Systemd management utility";
     mainProgram = "systemdgenie";
