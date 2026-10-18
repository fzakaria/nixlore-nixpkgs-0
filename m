From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i3status-rust: 0.36.1 -> 0.36.2, adopt
Date: Sun, 18 Oct 2026 16:00:09 +0000
Message-ID: <575648.patch.bb4b763bab84@nixpkgs.nixlore.dev>
In-Reply-To: <575648@nixpkgs.nixlore.dev>
References: <575648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575648/commits/bb4b763bab84fea58b5e7039092d8651f87ce117
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/greshake/i3status-rust/blob/v0.36.2/NEWS.md
diff: https://github.com/greshake/i3status-rust/compare/v0.36.1...v0.36.2t push -f
---
 pkgs/by-name/i3/i3status-rust/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/i3/i3status-rust/package.nix b/pkgs/by-name/i3/i3status-rust/package.nix
index cf895607d725..4da8b0fe99c1 100644
--- a/pkgs/by-name/i3/i3status-rust/package.nix
+++ b/pkgs/by-name/i3/i3status-rust/package.nix
@@ -15,6 +15,8 @@
   iproute2,
   pandoc,
   pipewire,
+  gitMinimal,
+  cmake,
   withICUCalendar ? false,
   withPipewire ? true,
   withNotmuch ? false,
@@ -22,22 +24,24 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "i3status-rust";
-  version = "0.36.1";
+  version = "0.36.2";
 
   src = fetchFromGitHub {
     owner = "greshake";
     repo = "i3status-rust";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tCMoYbsiVBX7GZZVhzAKuMFS1L7DITQZSUfQ6iQMofg=";
+    hash = "sha256-MdHCf3H4KQFPreaIGDfMByd3u4Tg56rbWd+HhwMhL1o=";
   };
 
-  cargoHash = "sha256-mnLl+JegA96z95VQqZ5d8bGYCf1PG/ip2LVyPm4HjVI=";
+  cargoHash = "sha256-3tS3P4CLoi5fUymYBomz4Ltmw6idzjflhfAIKfXIK8U=";
 
   nativeBuildInputs = [
     pkg-config
     makeWrapper
     installShellFiles
     pandoc
+    gitMinimal
+    cmake
   ]
   ++ (lib.optionals withPipewire [ rustPlatform.bindgenHook ]);
 
@@ -93,6 +97,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "i3status-rs";
     maintainers = with lib.maintainers; [
       backuitist
+      kybe236
     ];
     platforms = lib.platforms.linux;
   };
