From: "Payas Relekar" <payas@relekar.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] glas: drop
Date: Sat, 07 Nov 2026 08:58:45 +0000
Message-ID: <584338.patch.88ca2cf4649b@nixpkgs.nixlore.dev>
In-Reply-To: <584338@nixpkgs.nixlore.dev>
References: <584338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584338/commits/88ca2cf4649bb96c8cc4751e7934f9f5684bb173
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glas/package.nix | 36 --------------------------------
 pkgs/top-level/aliases.nix       |  1 +
 2 files changed, 1 insertion(+), 36 deletions(-)
 delete mode 100644 pkgs/by-name/gl/glas/package.nix

diff --git a/pkgs/by-name/gl/glas/package.nix b/pkgs/by-name/gl/glas/package.nix
deleted file mode 100644
index a9432e8fa75e..000000000000
--- a/pkgs/by-name/gl/glas/package.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "glas";
-  version = "0.2.3";
-
-  src = fetchFromGitHub {
-    owner = "maurobalbi";
-    repo = "glas";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-jMpFxzosaCedwsJ8URlR3Gd/mnlgSBEfA3oIymmEPFU=";
-  };
-
-  cargoHash = "sha256-uPCWHLqko361S/ThtWOP/XN1QFSHXv0dpYR3xweHqe0=";
-
-  doInstallCheck = true;
-  postInstallCheck = ''
-    $out/bin/glas --help > /dev/null
-  '';
-
-  meta = {
-    description = "Language server for the Gleam programming language";
-    homepage = "https://github.com/maurobalbi/glas";
-    changelog = "https://github.com/maurobalbi/glas/releases/tag/v${finalAttrs.version}";
-    license = with lib.licenses; [
-      asl20
-      mit
-    ];
-    mainProgram = "glas";
-    maintainers = with lib.maintainers; [ bhankas ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1069d3d780e7..299f77010625 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1071,6 +1071,7 @@ mapAliases {
   gjay = throw "'gjay' has been removed as it is unmaintained upstream"; # Added 2025-05-25
   gkrellm = throw "'gkrellm' has been removed as it depended on the deprecated GTK2 engine."; # Added 2026-07-30
   glabels = throw "'glabels' has been removed because it is no longer maintained. Consider using 'glabels-qt', which is an active fork."; # Added 2025-09-16
+  glas = throw "'glas' has been removed as it has been unmaintained for 2 years."; # Added 2026-11-11
   glaxnimate = kdePackages.glaxnimate; # Added 2025-09-17
   glew110 = warnAlias "'glew110' has been renamed to 'glew_1_10'" glew_1_10; # Added 2026-01-14
   glew-egl = throw "'glew-egl' has been renamed to/replaced by 'glew'"; # Converted to throw 2025-10-27
