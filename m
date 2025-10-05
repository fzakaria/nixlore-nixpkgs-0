From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.questionary: disable failing test
Date: Sun, 05 Oct 2025 20:05:18 +0000
Message-ID: <448944.patch.8cd4b4d834ce@nixpkgs.nixlore.dev>
In-Reply-To: <448944@nixpkgs.nixlore.dev>
References: <448944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448944/commits/8cd4b4d834cef1947889a76b03213eb8daf6f6eb
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test failure due to a newer version of prompt-toolkit adding a required param.
---
 pkgs/development/python-modules/questionary/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/questionary/default.nix b/pkgs/development/python-modules/questionary/default.nix
index fb7e93ec493e..a8f9ebbfd19e 100644
--- a/pkgs/development/python-modules/questionary/default.nix
+++ b/pkgs/development/python-modules/questionary/default.nix
@@ -37,6 +37,7 @@ buildPythonPackage rec {
     "test_blank_line_fix"
 
     # TypeError: Attrs.__new__() missing 1 required positional argument: 'dim'
+    # https://github.com/tmbo/questionary/issues/461
     "test_print_with_style"
   ];
 
