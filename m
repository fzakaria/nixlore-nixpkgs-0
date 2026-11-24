From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] pkgs/python/mk-python-derivation: remove impossible `or`
Date: Tue, 24 Nov 2026 19:50:39 +0000
Message-ID: <592689.patch.13e059bf62c9@nixpkgs.nixlore.dev>
In-Reply-To: <592689@nixpkgs.nixlore.dev>
References: <592689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592689/commits/13e059bf62c95413f0d141529a9ec630bc761500
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checked directly above.
---
 pkgs/development/interpreters/python/mk-python-derivation.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index d2b5f3cdfbde..7f00466bd5af 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -480,7 +480,7 @@ lib.extendMkDerivation {
 
           # Unsupported Python interpreter
           ${if meta ? problems.unsupportedPython then "unsupportedPython" else null} =
-            meta.problems.unsupportedPython or { }
+            meta.problems.unsupportedPython
             // {
               kind = "broken";
               message =
