From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] radicale: allow for bundling infcloud
Date: Fri, 19 Jun 2026 11:49:01 +0000
Message-ID: <533272.patch.0c36c0cd81c3@nixpkgs.nixlore.dev>
In-Reply-To: <533272@nixpkgs.nixlore.dev>
References: <533272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533272/commits/0c36c0cd81c3b869d6e8f008fda294c20000d603
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radicale/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/radicale/package.nix b/pkgs/by-name/ra/radicale/package.nix
index 3646eff73384..90ce600d5a85 100644
--- a/pkgs/by-name/ra/radicale/package.nix
+++ b/pkgs/by-name/ra/radicale/package.nix
@@ -1,8 +1,9 @@
 {
-  fetchFromGitHub,
   lib,
+  fetchFromGitHub,
   nixosTests,
   python3,
+  infcloud ? null,
 }:
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
@@ -45,6 +46,12 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   # skip tests which try to measure how long something takes; makes the build fail sometimes
   disabledTests = [ "delay" ];
 
+  # Since 3.5.0 Radicale allows for an optionally bundled InfCloud web client,
+  # no need for RadicaleInfcloud.
+  postInstall = lib.optionalString (infcloud != null) ''
+    ln -s '${infcloud}' $out/${python3.sitePackages}/radicale/web/internal_data/infcloud
+  '';
+
   passthru.tests = {
     inherit (nixosTests) radicale;
   };
