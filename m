From: "kazuya" <muftish20@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] voiceio: fix finalAttrs lambda parens
Date: Fri, 30 Oct 2026 22:38:09 +0000
Message-ID: <581164.patch.e5742837147a@nixpkgs.nixlore.dev>
In-Reply-To: <581164@nixpkgs.nixlore.dev>
References: <581164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581164/commits/e5742837147ad2bba878e270547148926cfae86f
X-GitHub-Login: kazuyaroz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/voiceio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vo/voiceio/package.nix b/pkgs/by-name/vo/voiceio/package.nix
index 6992109afd2b..82353ef4c19c 100644
--- a/pkgs/by-name/vo/voiceio/package.nix
+++ b/pkgs/by-name/vo/voiceio/package.nix
@@ -42,7 +42,7 @@ let
   # has PyGObject; voiceio finds it through VOICEIO_SYSTEM_PYTHON.
   systemPython = python3.withPackages (ps: runtimeDeps ++ [ ps.pygobject3 ]);
 in
-py.buildPythonApplication finalAttrs: {
+py.buildPythonApplication (finalAttrs: {
   pname = "voiceio";
   version = "1.15.1";
   pyproject = true;
@@ -135,4 +135,4 @@ py.buildPythonApplication finalAttrs: {
     platforms = lib.platforms.linux;
     maintainers = [ lib.maintainers.kazuya ];
   };
-}
+})
