From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.apprise: allow local networking for darwin tests
Date: Sun, 08 Nov 2026 00:05:34 +0000
Message-ID: <584758.patch.1c6f7fa95f94@nixpkgs.nixlore.dev>
In-Reply-To: <584758@nixpkgs.nixlore.dev>
References: <584758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584758/commits/1c6f7fa95f944a07ee4161975286ef8f52eb9d15
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/apprise/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/apprise/default.nix b/pkgs/development/python-modules/apprise/default.nix
index e5c3c0f352c7..5e12b40786ae 100644
--- a/pkgs/development/python-modules/apprise/default.nix
+++ b/pkgs/development/python-modules/apprise/default.nix
@@ -59,6 +59,9 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
   ];
 
+  # HTTP tests start local servers.
+  __darwinAllowLocalNetworking = true;
+
   postInstall = ''
     installManPage packaging/man/apprise.1
   '';
