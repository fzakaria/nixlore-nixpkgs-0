From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildPythonPackage: add comment to meta.problems.unsupportedPython
Date: Tue, 06 Oct 2026 13:05:48 +0000
Message-ID: <570872.patch.e26306bd976e@nixpkgs.nixlore.dev>
In-Reply-To: <570872@nixpkgs.nixlore.dev>
References: <570872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570872/commits/e26306bd976e76a6dc2684e666609891ada29249
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/mk-python-derivation.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 9eb202996e14..9735d0884fb9 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -449,6 +449,9 @@ lib.extendMkDerivation {
           in
           meta.problems or { }
           // {
+            ## Public meta.problems interface for all Python packages
+
+            # Unsupported Python interpreter
             ${if disabled' then "unsupportedPython" else null} = meta.problems.unsupportedPython or { } // {
               kind = "broken";
               message =
