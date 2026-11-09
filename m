From: "fazzi" <faaris.ansari@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stash-clipboard: add pkg-config to nativeBuildInputs
Date: Mon, 09 Nov 2026 16:20:40 +0000
Message-ID: <585557.patch.628dece5b4a6@nixpkgs.nixlore.dev>
In-Reply-To: <585557@nixpkgs.nixlore.dev>
References: <585557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585557/commits/628dece5b4a623eb09ce1e16d7c9c5a849d43248
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stash-clipboard/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/st/stash-clipboard/package.nix b/pkgs/by-name/st/stash-clipboard/package.nix
index 9e94199a99c2..69fb5781cbed 100644
--- a/pkgs/by-name/st/stash-clipboard/package.nix
+++ b/pkgs/by-name/st/stash-clipboard/package.nix
@@ -3,6 +3,7 @@
   rustPlatform,
   fetchFromGitHub,
   nix-update-script,
+  pkg-config,
   sqlite,
   createSymlinks ? true,
 }:
@@ -21,6 +22,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   __structuredAttrs = true;
 
+  nativeBuildInputs = [ pkg-config ];
   buildInputs = [ sqlite ];
 
   postInstall = lib.optionalString createSymlinks ''
