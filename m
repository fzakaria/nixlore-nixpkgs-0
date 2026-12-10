From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pyotp: add home-assistant.tests.components.otp to passthru.tests
Date: Thu, 10 Dec 2026 04:27:01 +0000
Message-ID: <600148.patch.79b576a6b3cb@nixpkgs.nixlore.dev>
In-Reply-To: <600148@nixpkgs.nixlore.dev>
References: <600148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600148/commits/79b576a6b3cbd18f7ae79e43438bab570faefb53
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210042701.A0wXenwBJGIIvkxH9UvRe1Fgrr98JvGR4uDjkO2dQ1w@z>

---
 pkgs/development/python-modules/pyotp/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pyotp/default.nix b/pkgs/development/python-modules/pyotp/default.nix
index 77ca2c4a0e9d..a268dbafe173 100644
--- a/pkgs/development/python-modules/pyotp/default.nix
+++ b/pkgs/development/python-modules/pyotp/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   hatch-vcs,
   hatchling,
+  home-assistant,
   unittestCheckHook,
 }:
 
@@ -28,6 +29,10 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "pyotp" ];
 
+  passthru.tests = {
+    home-assistant = home-assistant.tests.components.otp;
+  };
+
   meta = {
     changelog = "https://github.com/pyauth/pyotp/blob/v${finalAttrs.version}/Changes.rst";
     description = "Python One Time Password Library";
