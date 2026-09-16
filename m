From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.aiosmtplib: allow local networking on darwin to fix sandbox build
Date: Wed, 16 Sep 2026 14:04:26 +0000
Message-ID: <563909.patch.cbd44e095950@nixpkgs.nixlore.dev>
In-Reply-To: <563909@nixpkgs.nixlore.dev>
References: <563909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563909/commits/cbd44e0959504849a397a2d9bc64de0a888ae04d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiosmtplib/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/aiosmtplib/default.nix b/pkgs/development/python-modules/aiosmtplib/default.nix
index c0ed7578eaf0..523cec381f7c 100644
--- a/pkgs/development/python-modules/aiosmtplib/default.nix
+++ b/pkgs/development/python-modules/aiosmtplib/default.nix
@@ -39,6 +39,8 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "aiosmtplib" ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Module which provides a SMTP client";
     homepage = "https://github.com/cole/aiosmtplib";
