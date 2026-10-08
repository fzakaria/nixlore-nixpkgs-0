From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dyndnsc: fix build
Date: Thu, 08 Oct 2026 22:17:16 +0000
Message-ID: <571900.patch.9cfbdd94fde8@nixpkgs.nixlore.dev>
In-Reply-To: <571900@nixpkgs.nixlore.dev>
References: <571900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571900/commits/9cfbdd94fde85993a75f466cfa5d27993f86bf8d
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkg_resources was removed from setuptools, add pkg-resources-backport
which provides it.

Assisted-by: claude-opus-5-5
---
 pkgs/by-name/dy/dyndnsc/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/dy/dyndnsc/package.nix b/pkgs/by-name/dy/dyndnsc/package.nix
index 1dd0ce5f1895..e5570caf8317 100644
--- a/pkgs/by-name/dy/dyndnsc/package.nix
+++ b/pkgs/by-name/dy/dyndnsc/package.nix
@@ -28,6 +28,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     dnspython
     json-logging
     netifaces
+    pkg-resources-backport
     requests
     setuptools
     responses
