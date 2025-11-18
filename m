From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] wwcd: unstable-2022-02-05 -> 0-unstable-2022-02-05
Date: Tue, 18 Nov 2025 20:29:02 +0000
Message-ID: <462998.patch.faba4b42cae9@nixpkgs.nixlore.dev>
In-Reply-To: <462998@nixpkgs.nixlore.dev>
References: <462998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462998/commits/faba4b42cae90334a209119b84b4badfdb5044bc
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ww/wwcd/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ww/wwcd/package.nix b/pkgs/by-name/ww/wwcd/package.nix
index f2350f8b2853..d617ca376173 100644
--- a/pkgs/by-name/ww/wwcd/package.nix
+++ b/pkgs/by-name/ww/wwcd/package.nix
@@ -5,11 +5,12 @@
   autoreconfHook,
   pkg-config,
   check,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation {
   pname = "wwcd";
-  version = "unstable-2022-02-05";
+  version = "0-unstable-2022-02-05";
 
   src = fetchFromSourcehut {
     owner = "~bitfehler";
@@ -26,6 +27,10 @@ stdenv.mkDerivation {
 
   autoreconfFlags = [ "-if" ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
   meta = {
     description = "What would cron do? Read crontab entries from stdin and print time of next execution(s)";
     homepage = "https://git.sr.ht/~bitfehler/wwcd";
