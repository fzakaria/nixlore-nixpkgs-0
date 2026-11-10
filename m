From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jolt-tui: fix build with system sqlite
Date: Tue, 10 Nov 2026 16:36:55 +0000
Message-ID: <586235.patch.b71c02561260@nixpkgs.nixlore.dev>
In-Reply-To: <586235@nixpkgs.nixlore.dev>
References: <586235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586235/commits/b71c025612607288b83b29335e5a1030f8ba6e66
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/jolt-tui/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/jo/jolt-tui/package.nix b/pkgs/by-name/jo/jolt-tui/package.nix
index 847cb058ee83..c10a6d865743 100644
--- a/pkgs/by-name/jo/jolt-tui/package.nix
+++ b/pkgs/by-name/jo/jolt-tui/package.nix
@@ -3,6 +3,7 @@
   lib,
   pkg-config,
   rustPlatform,
+  sqlite,
   versionCheckHook,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -24,6 +25,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
 
+  buildInputs = [ sqlite ];
+
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
