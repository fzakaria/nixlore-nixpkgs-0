From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] agent-safehouse: 0.10.1 -> 0.11.0
Date: Mon, 13 Jul 2026 02:23:06 +0000
Message-ID: <541287.patch.bf291f75e135@nixpkgs.nixlore.dev>
In-Reply-To: <541287@nixpkgs.nixlore.dev>
References: <541287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541287/commits/bf291f75e1355785b1c159bd736604d71b8b33ce
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/eugene1g/agent-safehouse/compare/v0.10.1...v0.11.0
---
 pkgs/by-name/ag/agent-safehouse/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ag/agent-safehouse/package.nix b/pkgs/by-name/ag/agent-safehouse/package.nix
index ca43776cf6ec..4c3d91b3981d 100644
--- a/pkgs/by-name/ag/agent-safehouse/package.nix
+++ b/pkgs/by-name/ag/agent-safehouse/package.nix
@@ -2,18 +2,19 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  versionCheckHook,
   nix-update-script,
 }:
 
 stdenvNoCC.mkDerivation rec {
   pname = "safehouse";
-  version = "0.10.1";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "eugene1g";
     repo = "agent-safehouse";
     rev = "v" + version;
-    hash = "sha256-Nm04UnyQ2mVLkIIEspDd2vbdcJxZ17MH07fW6PvokJI=";
+    hash = "sha256-2GWxh5J9qqudc2QM/CACXpqJLcNULKSfTAHBzR++UAE=";
   };
 
   postPatch = "patchShebangs scripts bin";
@@ -37,6 +38,9 @@ stdenvNoCC.mkDerivation rec {
     runHook postInstall
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   meta = {
     description = "Sandbox your local AI agents so they can read/write only what they need";
     homepage = "https://github.com/eugene1g/agent-safehouse";
