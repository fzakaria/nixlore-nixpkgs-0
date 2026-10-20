From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] viceroy: fix build with rust 1.99
Date: Tue, 20 Oct 2026 17:28:36 +0000
Message-ID: <576484.patch.5dccdcb1427a@nixpkgs.nixlore.dev>
In-Reply-To: <576484@nixpkgs.nixlore.dev>
References: <576484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576484/commits/5dccdcb1427a55ef59ff342d2a3ec1b37828f0b3
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/viceroy/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/vi/viceroy/package.nix b/pkgs/by-name/vi/viceroy/package.nix
index 814f77e343c0..aaa95a84599c 100644
--- a/pkgs/by-name/vi/viceroy/package.nix
+++ b/pkgs/by-name/vi/viceroy/package.nix
@@ -19,6 +19,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-dkoKFEeM6DI6Iaypgexa18YjoLySnIX1YfUItySx1Q0=";
 
+  postPatch = ''
+    substituteInPlace src/lib.rs \
+      --replace-fail '#![cfg_attr(not(debug_assertions), deny(warnings))]' ""
+  '';
+
   cargoTestFlags = [
     "--package"
     "viceroy-lib"
