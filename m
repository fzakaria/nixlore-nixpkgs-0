From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] adslib: add updateScript
Date: Fri, 30 Jan 2026 08:47:07 +0000
Message-ID: <485257.patch.dd3cd009aa06@nixpkgs.nixlore.dev>
In-Reply-To: <485257@nixpkgs.nixlore.dev>
References: <485257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485257/commits/dd3cd009aa0663a73ea9a0bb51161b74ce41e67d
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adslib/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ad/adslib/package.nix b/pkgs/by-name/ad/adslib/package.nix
index 8c7849ed6344..06a77027786b 100644
--- a/pkgs/by-name/ad/adslib/package.nix
+++ b/pkgs/by-name/ad/adslib/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  unstableGitUpdater,
 }:
 
 stdenv.mkDerivation {
@@ -20,6 +21,8 @@ stdenv.mkDerivation {
     cp adslib.so $out/lib/adslib.so
   '';
 
+  passthru.updateScript = unstableGitUpdater { };
+
   meta = {
     description = "Beckhoff protocol to communicate with TwinCAT devices";
     homepage = "https://github.com/stlehmann/ADS";
