From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aws-encryption-sdk-cli: drop unused setuptools dependency
Date: Thu, 12 Nov 2026 11:28:26 +0000
Message-ID: <587144.patch.0acb1382a8ff@nixpkgs.nixlore.dev>
In-Reply-To: <587144@nixpkgs.nixlore.dev>
References: <587144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587144/commits/0acb1382a8fffb0c5a9b31d929f6435705b28da9
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkg_resources is no longer used since 4.3.0, which switched to
importlib.metadata for plugin discovery (aws/aws-encryption-sdk-cli#428).
---
 pkgs/by-name/aw/aws-encryption-sdk-cli/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/aw/aws-encryption-sdk-cli/package.nix b/pkgs/by-name/aw/aws-encryption-sdk-cli/package.nix
index f84188db63a5..bb65013f108e 100644
--- a/pkgs/by-name/aw/aws-encryption-sdk-cli/package.nix
+++ b/pkgs/by-name/aw/aws-encryption-sdk-cli/package.nix
@@ -34,7 +34,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     attrs
     aws-encryption-sdk
     base64io
-    setuptools # for pkg_resources
     urllib3
   ];
 
