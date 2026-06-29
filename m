From: "Matteo Bonesoli" <snifex@phnxdev.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] hare: modified hook: added hare tool support
Date: Mon, 29 Jun 2026 13:51:36 +0000
Message-ID: <536666.patch.de37bec7f744@nixpkgs.nixlore.dev>
In-Reply-To: <536666@nixpkgs.nixlore.dev>
References: <536666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536666/commits/de37bec7f7449ccb3c079bdbf33212c4f5f9de59
X-GitHub-Login: snifexx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hare/package.nix   | 5 ++++-
 pkgs/by-name/ha/hare/setup-hook.sh | 8 ++++++++
 2 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ha/hare/package.nix b/pkgs/by-name/ha/hare/package.nix
index a8ae59f0e60c..a6220e54711f 100644
--- a/pkgs/by-name/ha/hare/package.nix
+++ b/pkgs/by-name/ha/hare/package.nix
@@ -175,7 +175,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://harelang.org/";
     description = "Systems programming language designed to be simple, stable, and robust";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ sikmir ];
+    maintainers = with lib.maintainers; [
+      sikmir
+      snifexx
+    ];
     mainProgram = "hare";
     inherit (harec.meta) platforms badPlatforms;
   };
diff --git a/pkgs/by-name/ha/hare/setup-hook.sh b/pkgs/by-name/ha/hare/setup-hook.sh
index 388ed9bcf25f..5f532cdb06fc 100644
--- a/pkgs/by-name/ha/hare/setup-hook.sh
+++ b/pkgs/by-name/ha/hare/setup-hook.sh
@@ -7,6 +7,13 @@ addHarepath() {
     fi
 }
 
+addHareToolpath() {
+  local -r toolpath="${1-}/libexec/hare"
+  if [[ -d "$toolpath" ]]; then
+    addToSearchPath HARE_TOOLPATH "$toolpath"
+  fi
+}
+
 # Hare's stdlib should come after its third party libs, since the latter may
 # expand or shadow the former.
 readonly hareSetStdlibPhase='
@@ -34,3 +41,4 @@ HARECACHE="$(mktemp -d)"
 export HARECACHE
 
 addEnvHooks "$hostOffset" addHarepath
+addEnvHooks "$hostOffset" addHareToolpath
