From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uutils-procps: 0.0.1-unstable-2026-05-13 -> 0.0.1-unstable-2026-05-17
Date: Tue, 19 May 2026 21:50:37 +0000
Message-ID: <522081.patch.b73dbe0a2cd5@nixpkgs.nixlore.dev>
In-Reply-To: <522081@nixpkgs.nixlore.dev>
References: <522081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522081/commits/b73dbe0a2cd5c659d77dacd1ba15e3020f1d4845
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-procps/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/uu/uutils-procps/package.nix b/pkgs/by-name/uu/uutils-procps/package.nix
index c04b5e21d987..cfc9f4725ee7 100644
--- a/pkgs/by-name/uu/uutils-procps/package.nix
+++ b/pkgs/by-name/uu/uutils-procps/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "uutils-procps";
-  version = "0.0.1-unstable-2026-05-13";
+  version = "0.0.1-unstable-2026-05-17";
 
   src = fetchFromGitHub {
     owner = "uutils";
     repo = "procps";
-    rev = "c0b901770156504d1a2021794d5375b7f35a2112";
-    hash = "sha256-1aB/xFZaB9mvjYsHud0wajpdXKVKFLIFfeb9vpJebFQ=";
+    rev = "d688aee40781bcefb669979cfe858761c4fab240";
+    hash = "sha256-z40wxe2iDArGdEqKiDm2a459DmWFF/vIO7zvwKxeuFo=";
   };
 
-  cargoHash = "sha256-fv7bgnbuhE2XKxb7ZKL2Vjt+mmrdqK6bSVKRBdTgoRE=";
+  cargoHash = "sha256-uPq4IoVBb9qRYxD8nBLWpu62kdJpEc/XjlnvUzlzoR8=";
 
   cargoBuildFlags = [ "--workspace" ];
 
@@ -49,6 +49,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=test_pgrep::test_pidfile"
     # pgrep: pattern that searches for process name longer than 15 characters will result in zero matches
     "--skip=test_pgrep::test_pool_workqueue_release"
+    # can't fetch user info in sandbox
+    "--skip=test_w::test_option_short"
   ];
 
   passthru.updateScript = nix-update-script {
