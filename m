From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: drop the msg about structuredAttrs being enabled
Date: Thu, 08 Oct 2026 12:30:11 +0000
Message-ID: <571700.patch.c12e9071977c@nixpkgs.nixlore.dev>
In-Reply-To: <571700@nixpkgs.nixlore.dev>
References: <571700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571700/commits/c12e9071977c16e791a9907ad73f87b6bfae03cb
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With more and more packages enabling structuredAttrs, we get a lot of
noise during builds with every drv that has it enabled printing a msg.
---
 pkgs/stdenv/generic/setup.sh | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 9daea9ca9fb4..eed3f63d6144 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -27,7 +27,6 @@ fi
 
 if [[ -n "${NIX_ATTRS_JSON_FILE:-}" ]]; then
     __structuredAttrs=1
-    echo "structuredAttrs is enabled"
 
     _exportOutputsByName() {
         local outputName
