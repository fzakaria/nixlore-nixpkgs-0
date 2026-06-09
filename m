From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cursor-cli: preserve upstream binary name
Date: Tue, 09 Jun 2026 01:11:30 +0000
Message-ID: <529724.patch.58fefa7499ed@nixpkgs.nixlore.dev>
In-Reply-To: <529724@nixpkgs.nixlore.dev>
References: <529724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529724/commits/58fefa7499edf1ecbf8c7dc00c09f22875657c37
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cursor-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cu/cursor-cli/package.nix b/pkgs/by-name/cu/cursor-cli/package.nix
index 9abc46274cad..31e1d31ad2a6 100644
--- a/pkgs/by-name/cu/cursor-cli/package.nix
+++ b/pkgs/by-name/cu/cursor-cli/package.nix
@@ -45,9 +45,9 @@ stdenv.mkDerivation {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/bin $out/share/cursor-agent
-    cp -r * $out/share/cursor-agent/
-    ln -s $out/share/cursor-agent/cursor-agent $out/bin/cursor-agent
+    mkdir -p $out/bin $out/share/cursor-cli
+    cp -r * $out/share/cursor-cli/
+    ln -s $out/share/cursor-cli/agent $out/bin/agent
 
     runHook postInstall
   '';
@@ -66,7 +66,7 @@ stdenv.mkDerivation {
       andrewbastin
     ];
     platforms = builtins.attrNames sources;
-    mainProgram = "cursor-agent";
+    mainProgram = "agent";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
 }
