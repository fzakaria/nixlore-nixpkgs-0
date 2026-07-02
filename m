From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oci-cli: relax setuptools dependency
Date: Thu, 02 Jul 2026 06:01:52 +0000
Message-ID: <537686.patch.54f5dbbf9b66@nixpkgs.nixlore.dev>
In-Reply-To: <537686@nixpkgs.nixlore.dev>
References: <537686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537686/commits/54f5dbbf9b66ae51c71a3856a0bcc275d64a9585
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oci-cli 3.89.0 pins setuptools<81, but nixpkgs ships setuptools 82.
Relax the constraint so the runtime dependency check passes.

Assisted-by: Claude Code (claude-opus-4-8)
---
 pkgs/by-name/oc/oci-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/oc/oci-cli/package.nix b/pkgs/by-name/oc/oci-cli/package.nix
index 272b8c26090f..03793427dbac 100644
--- a/pkgs/by-name/oc/oci-cli/package.nix
+++ b/pkgs/by-name/oc/oci-cli/package.nix
@@ -66,6 +66,7 @@ py.pkgs.buildPythonApplication (finalAttrs: {
   ];
 
   pythonRelaxDeps = [
+    "setuptools"
     "click"
     "PyYAML"
     "cryptography"
