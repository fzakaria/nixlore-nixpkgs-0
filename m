From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fx-cast-bridge: patch mdns dependency to fix crashes on newer nodejs
Date: Tue, 17 Feb 2026 23:09:32 +0000
Message-ID: <491541.patch.014235aa1ac8@nixpkgs.nixlore.dev>
In-Reply-To: <491541@nixpkgs.nixlore.dev>
References: <491541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491541/commits/014235aa1ac84ca9386c57522020221d93f8626e
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fx/fx-cast-bridge/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/fx/fx-cast-bridge/package.nix b/pkgs/by-name/fx/fx-cast-bridge/package.nix
index b5276379abc0..4812bb8f8805 100644
--- a/pkgs/by-name/fx/fx-cast-bridge/package.nix
+++ b/pkgs/by-name/fx/fx-cast-bridge/package.nix
@@ -39,6 +39,14 @@ buildNpmPackage rec {
       --replace-fail "../../../" "../../"
   '';
 
+  # to support later versions of nodejs
+  # node_mdns is unmaintained so this is the best we can do
+  postConfigure = ''
+    substituteInPlace node_modules/mdns/lib/resolver_sequence_tasks.js --replace-fail \
+      'cares.getaddrinfo(req, host, family, 0, false)' \
+      'cares.getaddrinfo(req, host, family, 0, 0)'
+  '';
+
   dontNpmInstall = true;
   installPhase = ''
     runHook preInstall
