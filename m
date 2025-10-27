From: "Slava Gorbunov" <slava@fizlesh.org.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ghc: provide JavaScript CPP command for ghcjs build
Date: Mon, 27 Oct 2025 17:44:04 +0000
Message-ID: <456260.patch.1f167aa460ef@nixpkgs.nixlore.dev>
In-Reply-To: <456260@nixpkgs.nixlore.dev>
References: <456260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456260/commits/1f167aa460ef03acfe552fcad0410a512ec5fb79
X-GitHub-Login: sgrb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghc/common-hadrian.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index 9de5636d43a3..1097692029db 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -859,6 +859,12 @@ stdenv.mkDerivation (
       ghc-settings-edit "$settingsFile" \
       "windres command" "${toolPath "windres" installCC}"
     ''
+    + lib.optionalString stdenv.targetPlatform.isGhcjs ''
+      ghc-settings-edit "$settingsFile" \
+        "JavaScript CPP command" "${toolPath "cc" installCC}"
+      ghc-settings-edit "$settingsFile" \
+        "JavaScript CPP flags" "-E"
+    ''
     + ''
 
       # Install the bash completion file.
