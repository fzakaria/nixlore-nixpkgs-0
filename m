From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] emacs: remove meta.knownVulnerabilities of Emacs <30
Date: Tue, 21 Apr 2026 15:49:26 +0000
Message-ID: <512124.patch.e1b49e169133@nixpkgs.nixlore.dev>
In-Reply-To: <512124@nixpkgs.nixlore.dev>
References: <512124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512124/commits/e1b49e169133625954b69f0c046406ba9965c358
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Emacs 29 has been removed from Nixpkgs.  This is a small cleanup.
---
 pkgs/applications/editors/emacs/make-emacs.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index 0c44afee06e7..4f6162b51d59 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -507,9 +507,6 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     broken =
       (withNativeCompilation && !(stdenv.buildPlatform.canExecute stdenv.hostPlatform)) || withWebkitgtk;
-    knownVulnerabilities = lib.optionals (lib.versionOlder version "30") [
-      "CVE-2024-53920 CVE-2025-1244, please use newer versions such as emacs30"
-    ];
   }
   // meta;
 })
