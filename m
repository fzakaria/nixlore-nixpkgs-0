From: "Lukas Rieger" <gh@lukasrieger.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libation: add glib to runtimeDeps
Date: Sat, 07 Mar 2026 22:50:17 +0000
Message-ID: <497721.patch.a1c851ae03c8@nixpkgs.nixlore.dev>
In-Reply-To: <497721@nixpkgs.nixlore.dev>
References: <497721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497721/commits/a1c851ae03c87dad000aeddc3df0fb264640e3b0
X-GitHub-Login: 0x53A
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libglib is loaded via P/Invoke (dlopen) at runtime for the web view
login dialog, but was not included in runtimeDeps. This caused a
'Unable to load shared library libglib' error on NixOS.
---
 pkgs/by-name/li/libation/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libation/package.nix b/pkgs/by-name/li/libation/package.nix
index 8d6fe89aa473..c426bea3ddda 100644
--- a/pkgs/by-name/li/libation/package.nix
+++ b/pkgs/by-name/li/libation/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   dotnetCorePackages,
   wrapGAppsHook3,
+  glib,
   glew,
   gtk3,
   libxrandr,
@@ -56,6 +57,8 @@ buildDotnetModule rec {
     libxcursor
     # For file dialogs
     gtk3
+    # For web view (login dialog); loaded via P/Invoke at runtime
+    glib
   ];
 
   postInstall = ''
