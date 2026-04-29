From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.reflex-chakra: mark broken
Date: Wed, 29 Apr 2026 16:59:09 +0000
Message-ID: <514790.patch.4da9af3188db@nixpkgs.nixlore.dev>
In-Reply-To: <514790@nixpkgs.nixlore.dev>
References: <514790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514790/commits/4da9af3188db9327e52e486be1a5e404c716b31c
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reflex-chakra is developed by the reflex devs, they relied on a non-public function and simply failed to keep it updated with reflex.
---
 pkgs/development/python-modules/reflex-chakra/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/reflex-chakra/default.nix b/pkgs/development/python-modules/reflex-chakra/default.nix
index 3624dafe8bab..f1f77de34991 100644
--- a/pkgs/development/python-modules/reflex-chakra/default.nix
+++ b/pkgs/development/python-modules/reflex-chakra/default.nix
@@ -41,5 +41,6 @@ buildPythonPackage (finalAttrs: {
     changelog = "https://github.com/reflex-dev/reflex-chakra/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
+    broken = true; # ImportError: cannot import name '_issubclass' from 'reflex.utils.types'
   };
 })
