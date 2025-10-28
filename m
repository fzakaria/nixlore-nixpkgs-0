From: =?utf-8?q?Maximilian_G=C3=BCntner?= <code@mguentner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mkdocs-redoc-tag: fix broken checkPhase
Date: Tue, 28 Oct 2025 12:55:06 +0000
Message-ID: <456446.patch.87ab77ec959b@nixpkgs.nixlore.dev>
In-Reply-To: <456446@nixpkgs.nixlore.dev>
References: <456446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456446/commits/87ab77ec959bb8cd6b11ab450c1bf688b0288c2e
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

workaround for http://github.com/pallets/click/issues/824
---
 pkgs/development/python-modules/mkdocs-redoc-tag/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/mkdocs-redoc-tag/default.nix b/pkgs/development/python-modules/mkdocs-redoc-tag/default.nix
index 1b121ff00c78..0b0acf41e228 100644
--- a/pkgs/development/python-modules/mkdocs-redoc-tag/default.nix
+++ b/pkgs/development/python-modules/mkdocs-redoc-tag/default.nix
@@ -36,6 +36,8 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  pytestFlags = [ "-s" ];
+
   meta = with lib; {
     description = "MkDocs plugin supports for add Redoc UI in page";
     homepage = "https://github.com/blueswen/mkdocs-redoc-tag";
