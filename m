From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/32] soapyremote: 0.5.2-unstable-2024-01-24 -> 0.5.3
Date: Sat, 31 Oct 2026 12:31:46 +0000
Message-ID: <581390.patch.66c3f5fbe21f@nixpkgs.nixlore.dev>
In-Reply-To: <581390@nixpkgs.nixlore.dev>
References: <581390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581390/commits/66c3f5fbe21f4c74fdd75b05b1f24d37be355244
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soapyremote/package.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/so/soapyremote/package.nix b/pkgs/by-name/so/soapyremote/package.nix
index 75c56d2a57bb..4cedce98ff72 100644
--- a/pkgs/by-name/so/soapyremote/package.nix
+++ b/pkgs/by-name/so/soapyremote/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   soapysdr,
   avahi,
@@ -10,22 +9,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "soapyremote";
-  version = "0.5.2-unstable-2024-01-24";
+  version = "0.5.3";
 
   src = fetchFromGitHub {
     owner = "pothosware";
     repo = "SoapyRemote";
-    rev = "54caa5b2af348906607c5516a112057650d0873d";
-    hash = "sha256-uekElbcbX2P5TEufWEoP6tgUM/4vxgSQZu8qaBCSo18=";
+    tag = "soapy-remote-${finalAttrs.version}";
+    hash = "sha256-+/EhkPJa6IctQ1T82AO0l1Y47YOMRjAoL/QEXnVHOd4=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/pothosware/SoapyRemote/commit/40c3ef9053b63885b7444ce7e9ef00d2c7964c9d.patch";
-      hash = "sha256-kEx4gge+AQW/LSUyo+aWXlqDzXjoxCfn3pi2mk5xsNI=";
-    })
-  ];
-
   strictDeps = true;
   __structuredAttrs = true;
 
