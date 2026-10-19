From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-output-monitor: handle unknown activity and result types gracefully
Date: Mon, 19 Oct 2026 22:33:57 +0000
Message-ID: <576147.patch.3c59dba56688@nixpkgs.nixlore.dev>
In-Reply-To: <576147@nixpkgs.nixlore.dev>
References: <576147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576147/commits/3c59dba5668854bc6921a8ec99c06666ec97af33
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
---
 pkgs/by-name/ni/nix-output-monitor/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/ni/nix-output-monitor/package.nix b/pkgs/by-name/ni/nix-output-monitor/package.nix
index 2787df1ff622..6ae7f60f0149 100644
--- a/pkgs/by-name/ni/nix-output-monitor/package.nix
+++ b/pkgs/by-name/ni/nix-output-monitor/package.nix
@@ -1,4 +1,5 @@
 {
+  fetchpatch,
   haskell,
   haskellPackages,
   installShellFiles,
@@ -9,6 +10,16 @@ let
   inherit (haskell.lib.compose) justStaticExecutables overrideCabal;
 
   overrides = {
+    patches = [
+      # fix(json): handle unknown activity and result types gracefully
+      # https://github.com/maralorn/nix-output-monitor/pull/321 (merged)
+      (fetchpatch {
+        url = "https://github.com/maralorn/nix-output-monitor/commit/d48ff7935da72a5a5764ee8c5358d38417b0f337.patch";
+        stripLen = 1;
+        hash = "sha256-83jk9DwNJZFbPzG6g9G8fW165hLolA1MjyerpqN9T3s=";
+      })
+    ];
+
     passthru.updateScript = ./update.sh;
 
     # nom has unit-tests and golden-tests
