From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] electron: add libva and libkrb5 to the runtime path
Date: Sat, 03 Oct 2026 10:11:50 +0000
Message-ID: <569737.patch.e6bd04ef2bd5@nixpkgs.nixlore.dev>
In-Reply-To: <569737@nixpkgs.nixlore.dev>
References: <569737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569737/commits/e6bd04ef2bd5e22273b3c852b91de46dd7da0c17
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Electron reuses the unwrapped Chromium build but not its browser
wrapper, which supplies libva and libkrb5. Its VA-API and Negotiate
loaders therefore cannot find libva.so.2, libva-drm.so.2 and
libgssapi_krb5.so.2 when loading them by name.

Add the libraries to Electron's existing postFixup runtime path so
applications using the shared runtime can initialize these backends.
---
 pkgs/development/tools/electron/common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
index 2605a5484ebf..21f7c0532ede 100644
--- a/pkgs/development/tools/electron/common.nix
+++ b/pkgs/development/tools/electron/common.nix
@@ -14,9 +14,11 @@
   writers,
   substitute,
 
+  libkrb5,
   libnotify,
   libpulseaudio,
   libsecret,
+  libva,
   pipewire,
   speechd-minimal,
 
@@ -259,6 +261,8 @@ in
         libsecret
         libpulseaudio
         speechd-minimal
+        libkrb5
+        libva
       ];
     in
     base.postFixup
