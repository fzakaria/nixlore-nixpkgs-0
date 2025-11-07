From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests.freshrss.extensions: replace lxml-stubs with types-lxml
Date: Fri, 07 Nov 2025 12:35:20 +0000
Message-ID: <459444.patch.e44ebca0433a@nixpkgs.nixlore.dev>
In-Reply-To: <459444@nixpkgs.nixlore.dev>
References: <459444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459444/commits/e44ebca0433ad57c10328184f2781dd00c07d3c8
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lxml-stubs is broken, unmaintained upstream, and advertises types-lxml
as its successor [1].

Also don't skip type checking anymore as it now passes.

[1] https://github.com/lxml/lxml-stubs
---
 nixos/tests/freshrss/extensions.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/tests/freshrss/extensions.nix b/nixos/tests/freshrss/extensions.nix
index d956d4fe32fb..bf624a6041b6 100644
--- a/nixos/tests/freshrss/extensions.nix
+++ b/nixos/tests/freshrss/extensions.nix
@@ -16,9 +16,8 @@
     };
   extraPythonPackages = p: [
     p.lxml
-    p.lxml-stubs
+    p.types-lxml
   ];
-  skipTypeCheck = true;
 
   testScript = ''
     machine.wait_for_unit("multi-user.target")
