From: "Rine Amakawa" <Misaka13514@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mitmproxy: 12.2.3 -> 12.3.0
Date: Fri, 23 Oct 2026 02:08:40 +0000
Message-ID: <577623.patch.bc0fa0730939@nixpkgs.nixlore.dev>
In-Reply-To: <577623@nixpkgs.nixlore.dev>
References: <577623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577623/commits/bc0fa0730939167447d7224f5bc89f8797ea7b9a
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/mitmproxy/mitmproxy/blob/v12.3.0/CHANGELOG.md
---
 pkgs/development/python-modules/mitmproxy/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/mitmproxy/default.nix b/pkgs/development/python-modules/mitmproxy/default.nix
index 52ce74308c43..797bc68c1a46 100644
--- a/pkgs/development/python-modules/mitmproxy/default.nix
+++ b/pkgs/development/python-modules/mitmproxy/default.nix
@@ -3,6 +3,7 @@
   aioquic_1_2,
   argon2-cffi,
   asgiref,
+  backports-zstd,
   bcrypt,
   brotli,
   buildPythonPackage,
@@ -27,6 +28,7 @@
   pytest-timeout,
   pytest-xdist,
   pytestCheckHook,
+  pythonOlder,
   requests,
   ruamel-yaml,
   setuptools,
@@ -34,19 +36,18 @@
   tornado,
   urwid,
   wsproto,
-  zstandard,
 }:
 
 buildPythonPackage rec {
   pname = "mitmproxy";
-  version = "12.2.3";
+  version = "12.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mitmproxy";
     repo = "mitmproxy";
     tag = "v${version}";
-    hash = "sha256-YgM8GjWmWKxOZcahR3+9XO2Xyfu9v8rNgxKn/2oL35Y=";
+    hash = "sha256-jaXvXM87H3p4OIxAX5DlQzMjNmL8Jd/hpqOhQFp/4Hk=";
   };
 
   # pins many dependencies way to strict
@@ -82,8 +83,8 @@ buildPythonPackage rec {
     tornado
     urwid
     wsproto
-    zstandard
-  ];
+  ]
+  ++ lib.optionals (pythonOlder "3.14") [ backports-zstd ];
 
   nativeCheckInputs = [
     hypothesis
