From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] imgui: add passthru update
Date: Wed, 21 Oct 2026 05:12:30 +0000
Message-ID: <576692.patch.3db87e96ff8d@nixpkgs.nixlore.dev>
In-Reply-To: <576692@nixpkgs.nixlore.dev>
References: <576692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576692/commits/3db87e96ff8d3916ea5b3a5da37d7f116f60cc8a
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imgui/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/im/imgui/package.nix b/pkgs/by-name/im/imgui/package.nix
index 7af8ec3963a7..d1d1cd793ab0 100644
--- a/pkgs/by-name/im/imgui/package.nix
+++ b/pkgs/by-name/im/imgui/package.nix
@@ -14,6 +14,7 @@
   vulkan-headers,
   vulkan-loader,
   imgui,
+  nix-update-script,
 
   # NOTE: Not coming from vcpkg
   IMGUI_LINK_GLVND ?
@@ -134,6 +135,7 @@ stdenv.mkDerivation (finalAttrs: {
     tests = {
       demo = callPackage ./demo { };
     };
+    updateScript = nix-update-script { };
   };
 
   meta = {
