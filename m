From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib/tests/modules.sh: fix typo in shorthandOnlyDefines
Date: Thu, 28 Aug 2025 17:14:13 +0000
Message-ID: <437972.patch.a34745b5df2c@nixpkgs.nixlore.dev>
In-Reply-To: <437972@nixpkgs.nixlore.dev>
References: <437972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437972/commits/a34745b5df2ce46d2853c2d1aaae5c5d4acd8ba6
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index fbbccd8172f6..aa3be1ef7599 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -394,7 +394,7 @@ checkConfigOutput '^"pkgs\.\\"123\\"\.\\"with\\\\\\"quote\\"\.hello"$' options.p
 ## specialArgs should work
 checkConfigOutput '^"foo"$' config.submodule.foo ./declare-submoduleWith-special.nix
 
-## shorthandOnlyDefines config behaves as expected
+## shorthandOnlyDefinesConfig behaves as expected
 checkConfigOutput '^true$' config.submodule.config ./declare-submoduleWith-shorthand.nix ./define-submoduleWith-shorthand.nix
 checkConfigError 'is not of type `boolean' config.submodule.config ./declare-submoduleWith-shorthand.nix ./define-submoduleWith-noshorthand.nix
 checkConfigError "In module ..*define-submoduleWith-shorthand.nix., you're trying to define a value of type \`bool'\n\s*rather than an attribute set for the option" config.submodule.config ./declare-submoduleWith-noshorthand.nix ./define-submoduleWith-shorthand.nix
