From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.pygame-original: mark broken on python>=3.14
Date: Thu, 01 Jan 2026 15:26:48 +0000
Message-ID: <475917.patch.fd7f71e24bd2@nixpkgs.nixlore.dev>
In-Reply-To: <475917@nixpkgs.nixlore.dev>
References: <475917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475917/commits/fd7f71e24bd25e66c85c4d888ce1f9259edca473
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygame-original/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pygame-original/default.nix b/pkgs/development/python-modules/pygame-original/default.nix
index b18635e7d4b3..58e869518086 100644
--- a/pkgs/development/python-modules/pygame-original/default.nix
+++ b/pkgs/development/python-modules/pygame-original/default.nix
@@ -6,6 +6,7 @@
   replaceVars,
   fontconfig,
   python,
+  pythonAtLeast,
 
   # build-system
   cython,
@@ -134,5 +135,7 @@ buildPythonPackage rec {
     license = lib.licenses.lgpl21Plus;
     maintainers = with lib.maintainers; [ emilytrau ];
     platforms = lib.platforms.unix;
+    # https://github.com/pygame/pygame/issues/4706
+    broken = pythonAtLeast "3.14";
   };
 }
