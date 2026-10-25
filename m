From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] f1viewer: drop
Date: Sun, 25 Oct 2026 10:12:11 +0000
Message-ID: <578734.patch.e03d0a053fb8@nixpkgs.nixlore.dev>
In-Reply-To: <578734@nixpkgs.nixlore.dev>
References: <578734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578734/commits/e03d0a053fb88c274939469af443d7753ce5f1cd
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/f1/f1viewer/package.nix | 27 ---------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 27 deletions(-)
 delete mode 100644 pkgs/by-name/f1/f1viewer/package.nix

diff --git a/pkgs/by-name/f1/f1viewer/package.nix b/pkgs/by-name/f1/f1viewer/package.nix
deleted file mode 100644
index 8aaf0cda0a11..000000000000
--- a/pkgs/by-name/f1/f1viewer/package.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "f1viewer";
-  version = "2.7.0";
-
-  src = fetchFromGitHub {
-    owner = "SoMuchForSubtlety";
-    repo = "f1viewer";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-jXC2dENXuqicNQqTHyZKsjibDvjta/npQmf3+uivjX0=";
-  };
-
-  vendorHash = "sha256-UNeH3zxgssXxFpJws6nAL8EgXt0DRyAQfmlJWz/qyDg=";
-
-  meta = {
-    description = "TUI to view Formula 1 footage using VLC or another media player";
-    homepage = "https://github.com/SoMuchForSubtlety/f1viewer";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ michzappa ];
-    mainProgram = "f1viewer";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a276b2f082eb..c5759402e01e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -853,6 +853,7 @@ mapAliases {
   ex_doc = warnAlias "'ex_doc' is deprecated in favor of using the beamPackages sets. Use 'beamPackages.ex_doc' instead." beamPackages.ex_doc; # added 2026-06-15
   expidus = throw "'expidus' has been removed from nixpkgs due to it not being maintained"; # Added 2026-07-28
   ext4fuse = throw "'ext4fuse' has been removed as it is unmaintained, and depends on the unmaintained fuse2 library"; # added 2026-08-12
+  f1viewer = throw "'f1viewer' has been removed because it has been archived upstream on 2023-02-10"; # Added 2026-10-25
   f3d_egl = warnAlias "'f3d' now build with egl support by default, so `f3d_egl` is deprecated, consider using 'f3d' instead." f3d; # Added 2025-07-18
   Fabric = fabric; # Added 2026-06-29
   fabs = throw "'fabs' has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
