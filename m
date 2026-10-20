From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] buildPythonPackage: prefix internal problem messages with finalAttrs.name
Date: Tue, 20 Oct 2026 12:19:43 +0000
Message-ID: <576379.patch.3802bc4972d1@nixpkgs.nixlore.dev>
In-Reply-To: <576379@nixpkgs.nixlore.dev>
References: <576379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576379/commits/3802bc4972d1c0fd17e32ecd6e3c901b59884d67
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change meta.problems.buildPythonPacakge-internal-* prefix from
`buildPythonPackage: ` to `${finalAttrs.name}: `
The latter is easier to locate,
and the problem name already shows the former.
---
 pkgs/development/interpreters/python/mk-python-derivation.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index a8ac639fc149..f14b9a70e693 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -468,7 +468,7 @@ lib.extendMkDerivation {
                   posString = lib.optionalString (pos != null) "At ${pos.file}:${toString pos.line}\n";
                 in
                 ''
-                  buildPythonPackage: ${finalAttrs.name}: Overriding argument `disabled` with `<pkg>.overridePythonAttrs` is deprecated.
+                  ${finalAttrs.name}: Overriding argument `disabled` with `<pkg>.overridePythonAttrs` is deprecated.
                     Add/remove `meta.problems.unsupportedPython` instead.
                 ''
                 + posString;
@@ -483,7 +483,7 @@ lib.extendMkDerivation {
                 posString = lib.optionalString (pos != null) " at ${pos.file}:${toString pos.line}";
               in
               ''
-                `buildPythonPackage`/`buildPythonApplication`: Deprecated argument `stdenv` found${posString}
+                ${finalAttrs.name}: Deprecated argument `stdenv` found${posString}
                   Override `stdenv` with `buildPythonPackage.override` or `buildPythonApplication.override` instead.
               '';
           };
