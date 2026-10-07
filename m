From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] immich: add passthru.updateScript
Date: Wed, 07 Oct 2026 10:53:28 +0000
Message-ID: <571272.patch.07d8a16a79e1@nixpkgs.nixlore.dev>
In-Reply-To: <571272@nixpkgs.nixlore.dev>
References: <571272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571272/commits/07d8a16a79e103e28c7e068d500adc23ef2b810c
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/immich/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
index 1ba6f6727185..424a050a49cb 100644
--- a/pkgs/by-name/im/immich/package.nix
+++ b/pkgs/by-name/im/immich/package.nix
@@ -9,6 +9,7 @@
   nodejs,
   node-gyp,
   runCommand,
+  nix-update-script,
   nixosTests,
   immich-machine-learning,
   # build-time deps
@@ -230,6 +231,8 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
+    updateScript = nix-update-script { };
+
     tests = {
       inherit (nixosTests) immich immich-vectorchord-reindex;
     };
