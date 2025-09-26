From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sipp: 3.7.3-unstable-2025-01-22 -> 3.7.5
Date: Fri, 26 Sep 2025 06:48:48 +0000
Message-ID: <446257.patch.944905bbcd19@nixpkgs.nixlore.dev>
In-Reply-To: <446257@nixpkgs.nixlore.dev>
References: <446257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446257/commits/944905bbcd197f1cf6cd6654e5f9ef19495739dd
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SIPp/sipp/compare/464cf74c7321069b51c10f0c37f19ba16c2e7138...v3.7.5
---
 pkgs/by-name/si/sipp/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/si/sipp/package.nix b/pkgs/by-name/si/sipp/package.nix
index 0e07d4396ac8..5853b7c021fd 100644
--- a/pkgs/by-name/si/sipp/package.nix
+++ b/pkgs/by-name/si/sipp/package.nix
@@ -11,16 +11,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sipp";
-  version = "3.7.3-unstable-2025-01-22";
+  version = "3.7.5";
 
   src = fetchFromGitHub {
     owner = "SIPp";
     repo = "sipp";
-    rev = "464cf74c7321069b51c10f0c37f19ba16c2e7138";
-    hash = "sha256-mloeBKgDXmsa/WAUhlDsgNdhK8dpisGf3ti5UQQchJ8=";
-    leaveDotGit = true;
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-W5KOvBBaUmyYJshYEg39QpkS8rrpGSEj4g3NZD29YrY=";
   };
 
+  postPatch = ''
+    echo '#define SIPP_VERSION VERSION' > include/version.h
+    echo '#define VERSION "v${finalAttrs.version}"' >> include/version.h
+  '';
+
   cmakeFlags = [
     "-DUSE_PCAP=1"
     "-DUSE_SSL=1"
