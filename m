From: "Sirio Balmelli" <sirio@b-ad.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nrfutil: expose allExtensions and withAllExtensions in passthru
Date: Mon, 23 Feb 2026 14:24:14 +0000
Message-ID: <493341.patch.353ee206b5fd@nixpkgs.nixlore.dev>
In-Reply-To: <493341@nixpkgs.nixlore.dev>
References: <493341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493341/commits/353ee206b5fd4046df6a574f165a4214ad387fc0
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add dynamic extension discovery
via 'passthru.allExtensions' and 'passthru.withAllExtensions'.

This follows the tree-sitter pattern and makes it easy
for downstream consumers to enable all extensions.

Signed-off-by: Sirio Balmelli <sirio@b-ad.ch>
Assisted-by: openai/gpt-5.6-sol-fast via OpenCode
---
 pkgs/by-name/nr/nrfutil/package.nix | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/nr/nrfutil/package.nix b/pkgs/by-name/nr/nrfutil/package.nix
index 412dffe648d5..4507cde233f4 100644
--- a/pkgs/by-name/nr/nrfutil/package.nix
+++ b/pkgs/by-name/nr/nrfutil/package.nix
@@ -156,10 +156,21 @@ symlinkJoin {
         --zsh $(realpath "$out"/share/nrfutil-completion/scripts/zsh/_nrfutil)
     '';
 
-  passthru = {
-    updateScript = ./update.sh;
-    withExtensions = extensions: nrfutil.override { inherit extensions; };
-  };
+  passthru =
+    let
+      availableExtensions = lib.attrNames (
+        lib.removeAttrs platformSources.packages [
+          "nrfutil"
+          "nrfutil-completion"
+        ]
+      );
+    in
+    {
+      updateScript = ./update.sh;
+      allExtensions = availableExtensions;
+      withExtensions = extensions: nrfutil.override { inherit extensions; };
+      withAllExtensions = nrfutil.override { extensions = availableExtensions; };
+    };
 
   meta = sharedMeta // {
     mainProgram = "nrfutil";
