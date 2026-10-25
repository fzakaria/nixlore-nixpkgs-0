From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-app-engine-go-sdk: use cacert bundle instead of vendored CA bundles
Date: Sun, 25 Oct 2026 01:05:58 +0000
Message-ID: <578583.patch.daedbd0424cd@nixpkgs.nixlore.dev>
In-Reply-To: <578583@nixpkgs.nixlore.dev>
References: <578583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578583/commits/daedbd0424cdc709de52353ef05c593f6f4e6bfa
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5) with patchix
---
 pkgs/by-name/go/google-app-engine-go-sdk/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/go/google-app-engine-go-sdk/package.nix b/pkgs/by-name/go/google-app-engine-go-sdk/package.nix
index 16ef0b8e1665..b183bbcf873c 100644
--- a/pkgs/by-name/go/google-app-engine-go-sdk/package.nix
+++ b/pkgs/by-name/go/google-app-engine-go-sdk/package.nix
@@ -4,6 +4,7 @@
   fetchzip,
   python3Packages,
   makeWrapper,
+  cacert,
 }:
 
 with python3Packages;
@@ -30,6 +31,13 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/bin $out/share/
     cp -r "$src" "$out/share/go_appengine"
 
+    for f in lib/cacerts/cacerts.txt lib/cacerts/urlfetch_cacerts.txt \
+      lib/httplib2/httplib2/cacerts.txt lib/requests/requests/cacert.pem; do
+      chmod u+w "$(dirname "$out/share/go_appengine/$f")"
+      rm "$out/share/go_appengine/$f"
+      ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt "$out/share/go_appengine/$f"
+    done
+
     # create wrappers with correct env
     for i in goapp go-app-stager *.py; do
       makeWrapper "$out/share/go_appengine/$i" "$out/bin/$i" \
