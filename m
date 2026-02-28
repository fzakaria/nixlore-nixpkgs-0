From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] python3Packages.fs: move LC_ALL into env for structuredAttrs
Date: Sat, 28 Feb 2026 12:52:14 +0000
Message-ID: <495189.patch.52196259cd4c@nixpkgs.nixlore.dev>
In-Reply-To: <495189@nixpkgs.nixlore.dev>
References: <495189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495189/commits/52196259cd4cfe3042c9072d90e557686945c292
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/fs/default.nix b/pkgs/development/python-modules/fs/default.nix
index c0c97a5849e6..27f9a6d79850 100644
--- a/pkgs/development/python-modules/fs/default.nix
+++ b/pkgs/development/python-modules/fs/default.nix
@@ -54,7 +54,7 @@ buildPythonPackage rec {
     glibcLocales
   ];
 
-  LC_ALL = "en_US.utf-8";
+  env.LC_ALL = "en_US.utf-8";
 
   preCheck = ''
     HOME=$(mktemp -d)
