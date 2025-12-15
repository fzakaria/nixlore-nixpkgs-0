From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.kirigami: backport patch recommended by upstream
Date: Mon, 15 Dec 2025 16:34:19 +0000
Message-ID: <471072.patch.3ef8c4d143fa@nixpkgs.nixlore.dev>
In-Reply-To: <471072@nixpkgs.nixlore.dev>
References: <471072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471072/commits/3ef8c4d143fa2b36453a7cc7f95bc0c1e764cc90
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/frameworks/kirigami/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/kde/frameworks/kirigami/default.nix b/pkgs/kde/frameworks/kirigami/default.nix
index 8344d03c1dbb..39b7f8dca2db 100644
--- a/pkgs/kde/frameworks/kirigami/default.nix
+++ b/pkgs/kde/frameworks/kirigami/default.nix
@@ -6,6 +6,7 @@
   qtdeclarative,
   qt5compat,
   qqc2-desktop-style,
+  fetchpatch,
 }:
 # Kirigami has a runtime dependency on qqc2-desktop-style,
 # which has a build time dependency on Kirigami.
@@ -19,6 +20,13 @@ let
 
     patches = [
       ./rb-templates.patch
+
+      # Fix rendering issues in some applications
+      # FIXME: remove in next update
+      (fetchpatch {
+        url = "https://invent.kde.org/frameworks/kirigami/-/commit/19127672cd812d177192cf84da4107f9abed2934.diff";
+        hash = "sha256-dh1OwMTksbVTEsEDw4vfBarR3fyBaulQa8SSHsddht0=";
+      })
     ];
 
     extraNativeBuildInputs = [
