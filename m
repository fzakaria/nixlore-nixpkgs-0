From: "Dima" <dgoldin+github@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librewolf: optimizing build
Date: Thu, 29 Jan 2026 15:09:36 +0000
Message-ID: <485069.patch.9510e38a206b@nixpkgs.nixlore.dev>
In-Reply-To: <485069@nixpkgs.nixlore.dev>
References: <485069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485069/commits/9510e38a206b7228dd94da26f5302cc628b3e7e2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on linked conversations, removing debug symbols and
switching to thinlto. The purpose is to make the build more
manageable for the nix build infrastructure without sacrificing
too much.

For more details see https://github.com/NixOS/nixpkgs/issues/482250

(cherry picked from commit 0379eb58b548780c9816b431f3a8c154d0e57adc)
---
 pkgs/applications/networking/browsers/librewolf/librewolf.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/browsers/librewolf/librewolf.nix b/pkgs/applications/networking/browsers/librewolf/librewolf.nix
index a87745795204..2a964bb1ab76 100644
--- a/pkgs/applications/networking/browsers/librewolf/librewolf.nix
+++ b/pkgs/applications/networking/browsers/librewolf/librewolf.nix
@@ -11,6 +11,10 @@ rec {
   extraConfigureFlags = [
     "--with-unsigned-addon-scopes=app,system"
     "--disable-default-browser-agent"
+    # Flags based on discussion in https://github.com/NixOS/nixpkgs/issues/482250
+    "--disable-debug"
+    "--disable-debug-symbols"
+    "--enable-lto=thin,cross"
   ];
 
   extraPostPatch = ''
