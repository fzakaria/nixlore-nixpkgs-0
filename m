From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] writeTextFile: move file generation to installPhase
Date: Mon, 27 Apr 2026 15:43:32 +0000
Message-ID: <514080.patch.1e30b75ba241@nixpkgs.nixlore.dev>
In-Reply-To: <514080@nixpkgs.nixlore.dev>
References: <514080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514080/commits/1e30b75ba241a75bcd7fd587e55b46038b6d3b7b
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 10ad4ab187e3..a6b709287878 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -139,7 +139,9 @@ rec {
           destination;
         passAsFile = [ "text" ] ++ derivationArgs.passAsFile or [ ];
 
-        buildCommand = ''
+        installPhase = ''
+          runHook preInstall
+
           target=$out$destination
           mkdir -p "$(dirname "$target")"
 
@@ -153,6 +155,11 @@ rec {
             chmod +x "$target"
           fi
 
+          runHook postInstall
+        '';
+
+        buildCommand = ''
+          runPhase installPhase
           eval "$checkPhase"
         '';
 
