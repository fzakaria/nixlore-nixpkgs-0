From: "Notarin Steele" <424c414e4b@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/modules: expanded error message when no options defined
Date: Wed, 22 Apr 2026 04:58:55 +0000
Message-ID: <512256.patch.2488c0d414f9@nixpkgs.nixlore.dev>
In-Reply-To: <512256@nixpkgs.nixlore.dev>
References: <512256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512256/commits/2488c0d414f9c5d52eae285c0d898a9e1b6c7e33
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are three likely cases for this to display:
- option is being defined in config erroneously
- config is being defined before defining its option
- config is being defined before importing the module with its option definition

The first case was previously handled in the error message, now the other two are as well.

Co-authored-by: Johannes Kirschbauer <hsjobeki+github@gmail.com>
Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
---
 lib/modules.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 21ffbb9591c5..7165e92bf9fe 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -360,7 +360,11 @@ let
               throw ''
                 ${baseMsg}
 
-                It seems as if you're trying to declare an option by placing it into `config' rather than `options'!
+                It seems that your are providing `config` definitions in a module when no options are declared!
+
+                To resolve this, verify that:
+                - The option is declared in `options' (as options.${showOption (prefix ++ firstDef.prefix)})
+                - All modules that declare the option are included in `imports'.
               ''
             else
               throw ''
