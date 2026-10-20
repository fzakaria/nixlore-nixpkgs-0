From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xtb: fix updateScript with version-regex
Date: Tue, 20 Oct 2026 04:02:24 +0000
Message-ID: <576226.patch.9c8fcc21366e@nixpkgs.nixlore.dev>
In-Reply-To: <576226@nixpkgs.nixlore.dev>
References: <576226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576226/commits/9c8fcc21366e1e1454961913b526cd6dde5e3a40
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xt/xtb/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xt/xtb/package.nix b/pkgs/by-name/xt/xtb/package.nix
index 9157a6025f91..56d0fe6867ad 100644
--- a/pkgs/by-name/xt/xtb/package.nix
+++ b/pkgs/by-name/xt/xtb/package.nix
@@ -91,7 +91,10 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = true;
 
   passthru.updateScript = nix-update-script {
-    extraArgs = [ "--version=branch" ];
+    extraArgs = [
+      "--version=branch"
+      "--version-regex=v(\\d.*)"
+    ];
   };
 
   meta = {
