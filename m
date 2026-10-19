From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] beyond-identity: add zenity for the login approval prompt
Date: Mon, 19 Oct 2026 12:30:46 +0000
Message-ID: <575981.patch.899660236710@nixpkgs.nixlore.dev>
In-Reply-To: <575981@nixpkgs.nixlore.dev>
References: <575981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575981/commits/899660236710e7b3d61f2a45191306bd5a9e7c7d
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beyond-identity/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/be/beyond-identity/package.nix b/pkgs/by-name/be/beyond-identity/package.nix
index 27ea459d19f8..3684101c4e47 100644
--- a/pkgs/by-name/be/beyond-identity/package.nix
+++ b/pkgs/by-name/be/beyond-identity/package.nix
@@ -12,6 +12,7 @@
   gnome-keyring,
   polkit,
   polkit_gnome,
+  zenity,
 }:
 
 let
@@ -88,6 +89,8 @@ buildFHSEnv {
     gnome-keyring
     polkit
     polkit_gnome
+    # byndid asks for login approval via zenity, else a [y/n] on stdin
+    zenity
   ];
 
   # The URL handler is launched from the browser, outside the FHS env, so it
