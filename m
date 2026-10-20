From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] buildPythonPackage: fix pytestFlagsArray error message with null position
Date: Tue, 20 Oct 2026 12:19:42 +0000
Message-ID: <576379.patch.be9681fd495f@nixpkgs.nixlore.dev>
In-Reply-To: <576379@nixpkgs.nixlore.dev>
References: <576379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576379/commits/be9681fd495fef36352d4c53e088b5b3f7f989ff
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/interpreters/python/mk-python-derivation.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 4133a0f994db..a8ac639fc149 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -499,11 +499,12 @@ lib.extendMkDerivation {
       let
         deprecatedFlagNotEmpty =
           attrs ? pytestFlagsArray && attrs.pytestFlagsArray != null && attrs.pytestFlagsArray != [ ];
-        pos = builtins.unsafeGetAttrPos "pytestFlagsArray" attrs;
+        pos = unsafeGetAttrPos "pytestFlagsArray" attrs;
+        posString = optionalString (pos != null) " at ${pos.file}:${toString pos.line}";
       in
       {
         ${if deprecatedFlagNotEmpty then "pytestFlagsArray" else null} = throw ''
-          buildPythonPackage: Deprecated flag pytestFlagsArray found at ${pos.file}:${toString pos.line}
+          buildPythonPackage: Deprecated flag pytestFlagsArray found${posString}
             Use pytestFlags or (enabled|disabled)(TestPaths|Tests|TestMarks) instead.
         '';
       }
