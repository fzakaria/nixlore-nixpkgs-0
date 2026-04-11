From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phonon: disable experimental library to fix build with newer clang
Date: Sat, 11 Apr 2026 02:53:14 +0000
Message-ID: <508812.patch.ee62012a92e5@nixpkgs.nixlore.dev>
In-Reply-To: <508812@nixpkgs.nixlore.dev>
References: <508812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508812/commits/ee62012a92e56a45d6f9d2de7c326c8c04e96fc0
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The experimental library is an unstable upstream API and should not be exposed by distribution builds. Disabling it also avoids the newer-Clang build failure on Darwin.

Assisted-by: Pi (OpenAI Codex GPT-5.6-sol)
---
 pkgs/kde/misc/phonon/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/kde/misc/phonon/default.nix b/pkgs/kde/misc/phonon/default.nix
index 76e57f30b3a5..a822d0e112ab 100644
--- a/pkgs/kde/misc/phonon/default.nix
+++ b/pkgs/kde/misc/phonon/default.nix
@@ -33,6 +33,8 @@ mkKdeDerivation rec {
   cmakeFlags = [
     "-DPHONON_BUILD_QT5=0"
     "-DPHONON_BUILD_QT6=1"
+    # Do not expose upstream's unstable experimental API.
+    (lib.cmakeBool "PHONON_BUILD_EXPERIMENTAL" false)
   ];
 
   meta.license = with lib.licenses; [
