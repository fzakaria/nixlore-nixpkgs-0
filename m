From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unifi: mark vulnerable
Date: Sat, 21 Mar 2026 00:05:43 +0000
Message-ID: <501798.patch.e1d4673b29e3@nixpkgs.nixlore.dev>
In-Reply-To: <501798@nixpkgs.nixlore.dev>
References: <501798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501798/commits/e1d4673b29e33be5296070e847f2063516f6c2bc
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: Fixed on master.
---
 pkgs/by-name/un/unifi/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/un/unifi/package.nix b/pkgs/by-name/un/unifi/package.nix
index 4ee170e5e183..676567468f5d 100644
--- a/pkgs/by-name/un/unifi/package.nix
+++ b/pkgs/by-name/un/unifi/package.nix
@@ -42,6 +42,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://www.ui.com";
     description = "Controller for Ubiquiti UniFi access points";
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    knownVulnerabilities = [
+      "The following vulnerabilities are fixed in version 9.0.118 and 10.1.89:"
+      "CVE-2026-22557 (CVSSv3.1 10.0/Critical)"
+      "CVE-2026-22558 (CVSSv3.1 7.7/High)"
+      "Version 10.1.89 is packaged in Nixpkgs' unstable branch, and contains some breaking changes compared to this version."
+      "Please see https://community.ui.com/releases/Security-Advisory-Bulletin-062-062/c29719c0-405e-4d4a-8f26-e343e99f931b for more information."
+    ];
     license = lib.licenses.unfree;
     platforms = [
       "x86_64-linux"
