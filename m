From: =?utf-8?q?Na=C3=AFm_Camille_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bcc: apply upstream patch
Date: Fri, 01 May 2026 18:34:15 +0000
Message-ID: <515569.patch.b4b1ca25b06a@nixpkgs.nixlore.dev>
In-Reply-To: <515569@nixpkgs.nixlore.dev>
References: <515569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515569/commits/b4b1ca25b06a35cd2dedb441d7f632ba77188861
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes an issue with recent kernels (6.19 and later).
---
 pkgs/by-name/bc/bcc/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/bc/bcc/package.nix b/pkgs/by-name/bc/bcc/package.nix
index 8f1b3f9d310d..8d720a8dadb5 100644
--- a/pkgs/by-name/bc/bcc/package.nix
+++ b/pkgs/by-name/bc/bcc/package.nix
@@ -5,6 +5,7 @@
   cmake,
   elfutils,
   fetchFromGitHub,
+  fetchpatch,
   flex,
   iperf,
   lib,
@@ -43,6 +44,12 @@ python3Packages.buildPythonApplication rec {
     (replaceVars ./absolute-ausyscall.patch {
       ausyscall = lib.getExe' audit "ausyscall";
     })
+
+    (fetchpatch {
+      # https://github.com/iovisor/bcc/issues/5501
+      url = "https://github.com/iovisor/bcc/commit/c3f35ecca18b1ce926bd272f60f6d4465656a80b.patch";
+      hash = "sha256-Fr5SqDUpQzZj8yPST0V1QExNMCSoRbOXG5ZaChDXTZQ=";
+    })
   ];
 
   build-system = [ python3Packages.setuptools ];
