From: "Matt Moriarity" <matt@mattmoriarity.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haproxy: remove cve patch
Date: Tue, 07 Oct 2025 03:57:54 +0000
Message-ID: <449347.patch.e10577327c05@nixpkgs.nixlore.dev>
In-Reply-To: <449347@nixpkgs.nixlore.dev>
References: <449347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449347/commits/e10577327c050f4f604bfc06492d3f13a51efe34
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the commit for this is included in v3.2.6 already, so it doesn't apply
and fails the build.
---
 pkgs/by-name/ha/haproxy/package.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/by-name/ha/haproxy/package.nix b/pkgs/by-name/ha/haproxy/package.nix
index 1310b45ea1fa..c352baf14319 100644
--- a/pkgs/by-name/ha/haproxy/package.nix
+++ b/pkgs/by-name/ha/haproxy/package.nix
@@ -50,14 +50,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-rWMLawtz4dEYrM5Fj+wb8efQ5ClTDyZo7FgvT4u3jmU=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "CVE-2025-11230.patch";
-      url = "https://github.com/haproxy/haproxy/commit/06675db4bf234ed17e14305f1d59259d2fe78b06.patch";
-      hash = "sha256-ULHN2gj4TZHUEDIJ6FAaRoyth/wz4VhXOf6maFfkhJA=";
-    })
-  ];
-
   buildInputs = [
     sslPkg
     zlib
