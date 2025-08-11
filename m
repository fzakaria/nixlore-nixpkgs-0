From: "Qubasa" <consulting@qube.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ddns-updater: Fix stuck-in-dns-resolver error
Date: Mon, 11 Aug 2025 09:33:34 +0000
Message-ID: <432758.patch.498d57b21558@nixpkgs.nixlore.dev>
In-Reply-To: <432758@nixpkgs.nixlore.dev>
References: <432758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432758/commits/498d57b2155871dfb51e8c81bc5272607219a083
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dd/ddns-updater/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/dd/ddns-updater/package.nix b/pkgs/by-name/dd/ddns-updater/package.nix
index 1d3364428a5b..e86cf26291d2 100644
--- a/pkgs/by-name/dd/ddns-updater/package.nix
+++ b/pkgs/by-name/dd/ddns-updater/package.nix
@@ -2,6 +2,7 @@
   buildGoModule,
   fetchFromGitHub,
   lib,
+  makeWrapper,
   nixosTests,
   nix-update-script,
 }:
@@ -25,6 +26,13 @@ buildGoModule rec {
 
   subPackages = [ "cmd/ddns-updater" ];
 
+  nativeBuildInputs = [ makeWrapper ];
+
+  postInstall = ''
+    wrapProgram $out/bin/ddns-updater \
+      --set GODEBUG "netdns=go"
+  '';
+
   passthru = {
     tests = {
       inherit (nixosTests) ddns-updater;
