From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/48] python314Packages.reactivex: disable
Date: Wed, 04 Feb 2026 06:20:01 +0000
Message-ID: <486830.patch.072199acadbd@nixpkgs.nixlore.dev>
In-Reply-To: <486830@nixpkgs.nixlore.dev>
References: <486830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486830/commits/072199acadbd788ab8dff1415f45b8a2830863a4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/reactivex/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/reactivex/default.nix b/pkgs/development/python-modules/reactivex/default.nix
index d09aebab8814..af91ed442274 100644
--- a/pkgs/development/python-modules/reactivex/default.nix
+++ b/pkgs/development/python-modules/reactivex/default.nix
@@ -5,6 +5,7 @@
   poetry-core,
   pytest-asyncio,
   pytestCheckHook,
+  pythonAtLeast,
   typing-extensions,
 }:
 
@@ -13,6 +14,9 @@ buildPythonPackage rec {
   version = "4.1.0";
   pyproject = true;
 
+  # https://github.com/ReactiveX/RxPY/issues/737
+  disabled = pythonAtLeast "3.14";
+
   src = fetchFromGitHub {
     owner = "ReactiveX";
     repo = "RxPY";
