From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raffi: fix build with system sqlite
Date: Wed, 11 Nov 2026 18:31:53 +0000
Message-ID: <586843.patch.29e2ff359c0d@nixpkgs.nixlore.dev>
In-Reply-To: <586843@nixpkgs.nixlore.dev>
References: <586843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586843/commits/29e2ff359c0d65312649e71550f915291485a66e
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raffi/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ra/raffi/package.nix b/pkgs/by-name/ra/raffi/package.nix
index d945510a5e2b..da389b9045da 100644
--- a/pkgs/by-name/ra/raffi/package.nix
+++ b/pkgs/by-name/ra/raffi/package.nix
@@ -7,6 +7,7 @@
   fuzzel,
   wayland,
   libxkbcommon,
+  sqlite,
   writableTmpDirAsHomeHook,
   additionalPrograms ? [ ],
 }:
@@ -33,6 +34,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     wayland
     libxkbcommon
+    sqlite
   ];
 
   preCheck = ''
