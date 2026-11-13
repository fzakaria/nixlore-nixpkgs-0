From: "Jan-Florian Hilgenberg" <florianhilgenberg@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] naps2: add libappindicator to the runtime dependencies
Date: Fri, 13 Nov 2026 11:54:15 +0000
Message-ID: <587630.patch.34b0c7dfb9c8@nixpkgs.nixlore.dev>
In-Reply-To: <587630@nixpkgs.nixlore.dev>
References: <587630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587630/commits/34b0c7dfb9c8a6655011b8738a9182c78847cfb3
X-GitHub-Login: vacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The scanner sharing server shows a tray indicator, which needs
libappindicator3.so.1.  Without it the service dies with a
DllNotFoundException.

Assisted-by: OpenCode (minimax-m3:cloud)
---
 pkgs/by-name/na/naps2/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/na/naps2/package.nix b/pkgs/by-name/na/naps2/package.nix
index 9688fc3c4497..6013a367104e 100644
--- a/pkgs/by-name/na/naps2/package.nix
+++ b/pkgs/by-name/na/naps2/package.nix
@@ -11,6 +11,7 @@
   sane-backends,
   libnotify,
   libtiff,
+  libappindicator,
 }:
 
 buildDotnetModule rec {
@@ -52,6 +53,7 @@ buildDotnetModule rec {
     sane-backends
     libnotify
     libtiff
+    libappindicator
   ];
 
   postInstall = ''
