From: "Bad3r" <github@unsigned.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pyimg4: unbreak by building against asn1_2
Date: Mon, 24 Aug 2026 04:09:55 +0000
Message-ID: <555937.patch.64192125d794@nixpkgs.nixlore.dev>
In-Reply-To: <555937@nixpkgs.nixlore.dev>
References: <555937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555937/commits/64192125d7944834852c07de0598ffe88f69086d
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Marked broken in ef300f432152 because asn1 is 3.3.0 and pyimg4 pins asn1<3.0.0. The pin is not stale metadata: with the
constraint relaxed, 5 of 7 tests fail with "asn1.core.Error: Expecting bytes or a subclass of io.RawIOBase or
BufferedIOBase. Get <class list> instead" and "UnexpectedTagError: Expected tag of type IA5String, got
PrintableString", because Decoder.read() no longer returns the raw content octets that parser.py re-parses and
re-emits.

Upstream declined the port in m1stadev/PyIMG4#59 ("pyimg4 should be refactored around it first") and has not released
since v0.8.8, so build against asn1_2 rather than patch. This unblocks ipsw-parser and pymobiledevice3, which fail to
evaluate through pyimg4. A port is proposed in m1stadev/PyIMG4#63; once released, this can move back to asn1.

Validation: nix-build -A python3Packages.pyimg4 (7 passed, 5 deselected), -A python3Packages.ipsw-parser,
-A python3Packages.pymobiledevice3 (56 passed, 1 xfailed); nix-store -qR on the pymobiledevice3 output shows asn1 2.8.0
only, no collision with 3.3.0.

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/development/python-modules/pyimg4/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyimg4/default.nix b/pkgs/development/python-modules/pyimg4/default.nix
index 2afacff46928..6ace5ef027e5 100644
--- a/pkgs/development/python-modules/pyimg4/default.nix
+++ b/pkgs/development/python-modules/pyimg4/default.nix
@@ -1,6 +1,6 @@
 {
   apple-compress,
-  asn1,
+  asn1_2,
   buildPythonPackage,
   click,
   fetchFromGitHub,
@@ -37,7 +37,8 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
-    asn1
+    # upstream pins asn1<3.0.0: https://github.com/m1stadev/PyIMG4/pull/59
+    asn1_2
     click
     pycryptodome
     pylzss
@@ -66,8 +67,6 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    # https://github.com/m1stadev/PyIMG4/pull/59
-    broken = lib.versionAtLeast asn1.version "3";
     changelog = "https://github.com/m1stadev/PyIMG4/releases/tag/${src.tag}";
     description = "Python library/CLI tool for parsing Apple's Image4 format";
     homepage = "https://github.com/m1stadev/PyIMG4";
