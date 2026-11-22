From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Revert "mitmproxy: use aioquic_1_2"
Date: Sun, 22 Nov 2026 08:01:34 +0000
Message-ID: <591631.patch.a2c5339d806a@nixpkgs.nixlore.dev>
In-Reply-To: <591631@nixpkgs.nixlore.dev>
References: <591631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591631/commits/a2c5339d806a8f7f433f7beb83efc7ca034619b0
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This partially reverts commit f3838a5edc746a4f9f168aaeb52ea6a28cf8199f.
---
 pkgs/by-name/mi/mitmproxy/package.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/by-name/mi/mitmproxy/package.nix b/pkgs/by-name/mi/mitmproxy/package.nix
index 464d1e6a92e4..468d41a92ce1 100644
--- a/pkgs/by-name/mi/mitmproxy/package.nix
+++ b/pkgs/by-name/mi/mitmproxy/package.nix
@@ -1,11 +1,4 @@
 { python3Packages }:
 
-let
-  pythonPackages = python3Packages.overrideScope (
-    final: prev: {
-      aioquic = final.aioquic_1_2;
-    }
-  );
-in
-with pythonPackages;
+with python3Packages;
 toPythonApplication mitmproxy
