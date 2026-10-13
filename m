From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinxHook: fix sphinxBuilders with __structuredAttrs
Date: Tue, 13 Oct 2026 03:58:50 +0000
Message-ID: <573479.patch.0608057d5727@nixpkgs.nixlore.dev>
In-Reply-To: <573479@nixpkgs.nixlore.dev>
References: <573479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573479/commits/0608057d5727a5629f5d9056042ef5d6504d187b
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when `__structuredAttrs` is true and `sphinxBuilders` has multiple
entries (e.g. `sphinxBuilders = [ "html" "man" ]`), the current code
just ignores all but the first. this is currently observed with
`borgbackup`. to deal with this, simply port to `concatTo`, the
primitive explicitly designed to handle arrays and strings in this way.
---
 pkgs/development/interpreters/python/hooks/sphinx-hook.sh | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/development/interpreters/python/hooks/sphinx-hook.sh b/pkgs/development/interpreters/python/hooks/sphinx-hook.sh
index b077438323dd..2d72d3d96caf 100644
--- a/pkgs/development/interpreters/python/hooks/sphinx-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/sphinx-hook.sh
@@ -30,11 +30,7 @@ buildSphinxPhase() {
         exit 1
     fi
 
-    if [ -n "${sphinxBuilders-}" ]; then
-        eval "__sphinxBuilders=($sphinxBuilders)"
-    else
-        __sphinxBuilders=(html)
-    fi
+    concatTo __sphinxBuilders sphinxBuilders=html
 
     for __builder in "${__sphinxBuilders[@]}"; do
         echo "Executing sphinx-build with ${__builder} builder"
