From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] buildPythonPackage: prioritise meta.problems over argument disabled
Date: Tue, 06 Oct 2026 08:16:30 +0000
Message-ID: <570803.patch.0f435c947a04@nixpkgs.nixlore.dev>
In-Reply-To: <570803@nixpkgs.nixlore.dev>
References: <570803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570803/commits/0f435c947a04967289e5f1c19d0ff57aca1c4a8e
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When meta.problems is specified, either by calling buildPythonPackage
or by overriding with <pkg>.overridePythonAttrs,
prioritise the presence of meta.problems.unsupportedPython
over the argument disabled.
---
 pkgs/development/interpreters/python/mk-python-derivation.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index ba2f56b7c7b8..233a12912333 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -438,7 +438,7 @@ lib.extendMkDerivation {
       // {
         problems =
           let
-            disabled' = meta ? problems.unsupportedPython || disabled;
+            disabled' = if meta ? problems then meta.problems ? unsupportedPython else disabled;
           in
           meta.problems or { }
           // {
