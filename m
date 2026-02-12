From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python2Packages.mkPythonDerivation: move LANG into env for structuredAttrs
Date: Thu, 12 Feb 2026 10:25:33 +0000
Message-ID: <489751.patch.0efd1693f75d@nixpkgs.nixlore.dev>
In-Reply-To: <489751@nixpkgs.nixlore.dev>
References: <489751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489751/commits/0efd1693f75d9090f4ddfb086a78704150e6e0c3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/python2/mk-python-derivation.nix     | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/python2/mk-python-derivation.nix b/pkgs/development/interpreters/python/python2/mk-python-derivation.nix
index 4bdda1506290..817225bcc47c 100644
--- a/pkgs/development/interpreters/python/python2/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/python2/mk-python-derivation.nix
@@ -248,7 +248,10 @@ let
 
         inherit strictDeps;
 
-        LANG = "${if python.stdenv.hostPlatform.isDarwin then "en_US" else "C"}.UTF-8";
+        env = {
+          LANG = "${if python.stdenv.hostPlatform.isDarwin then "en_US" else "C"}.UTF-8";
+        }
+        // (attrs.env or { });
 
         # Python packages don't have a checkPhase, only an installCheckPhase
         doCheck = false;
