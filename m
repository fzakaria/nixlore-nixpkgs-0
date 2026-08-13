From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.timy: modernize
Date: Thu, 13 Aug 2026 14:34:56 +0000
Message-ID: <552318.patch.b2eb14ad42cb@nixpkgs.nixlore.dev>
In-Reply-To: <552318@nixpkgs.nixlore.dev>
References: <552318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552318/commits/b2eb14ad42cbb0060fa9c1043e9b113330854693
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/timy/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/timy/default.nix b/pkgs/development/python-modules/timy/default.nix
index 87c3ab51e72f..28eefb04070a 100644
--- a/pkgs/development/python-modules/timy/default.nix
+++ b/pkgs/development/python-modules/timy/default.nix
@@ -11,6 +11,8 @@ buildPythonPackage {
   version = "0.4.2";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "ramonsaraiva";
     repo = "timy";
@@ -24,6 +26,8 @@ buildPythonPackage {
     pytestCheckHook
   ];
 
+  pythonImportsCheck = [ "timy" ];
+
   meta = {
     description = "Minimalist measurement of python code time";
     homepage = "https://github.com/ramonsaraiva/timy";
