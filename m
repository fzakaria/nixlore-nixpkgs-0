From: "Bad3r" <github@unsigned.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.smart-meter-texas: build against asn1_2
Date: Mon, 24 Aug 2026 04:09:56 +0000
Message-ID: <555937.patch.0d127b7d8b5b@nixpkgs.nixlore.dev>
In-Reply-To: <555937@nixpkgs.nixlore.dev>
References: <555937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555937/commits/0d127b7d8b5b2d71c1a6fd62075b9932a11e9afb
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ClientSSLContext._find_ca_issuers_uri() walks an X.509 authorityInfoAccess extension by recursing through
Decoder.enter()/leave() while looping on Decoder.eof(). asn1 3.0.0 made eof() relative to the whole input rather than
the entered container, so the loop runs past the end of a container, peek() returns None, and the next tag.typ access
raises AttributeError.

It only shows up when authorityInfoAccess holds more than one AccessDescription. That is the common real-world layout
(OCSP first, then caIssuers), and it is why this was not caught: doCheck is false because upstream ships no tests, and
get_ca_issuers_uri() wraps the call in "except Exception", so on asn1 3.x the failure is swallowed and logged as
"Failed to lookup CA Issuers URI value" while the function silently returns None.

Reproduced on a hand-built DER authorityInfoAccess with two AccessDescriptions: asn1 2.8.0 returns the caIssuers URI,
asn1 3.3.0 raises "AttributeError: NoneType object has no attribute typ". Upstream requires asn1>=2.4.1, so 2.8.0
satisfies it without relaxing anything.

Validation: nix-build -A python3Packages.smart-meter-texas.

Assisted-by: Claude Code (claude-opus-5)
---
 .../python-modules/smart-meter-texas/default.nix            | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/smart-meter-texas/default.nix b/pkgs/development/python-modules/smart-meter-texas/default.nix
index 623ac30c6a81..d2551a350cec 100644
--- a/pkgs/development/python-modules/smart-meter-texas/default.nix
+++ b/pkgs/development/python-modules/smart-meter-texas/default.nix
@@ -3,7 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   aiohttp,
-  asn1,
+  asn1_2,
   python-dateutil,
   setuptools,
   tenacity,
@@ -30,7 +30,9 @@ buildPythonPackage rec {
 
   dependencies = [
     aiohttp
-    asn1
+    # _find_ca_issuers_uri() recurses with enter()/leave() and loops on eof(),
+    # which is only container-relative in asn1 2.x
+    asn1_2
     python-dateutil
     tenacity
   ];
