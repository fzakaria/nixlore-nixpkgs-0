From: "Jonathan Dickinson" <id@jonathan.dickinson.id>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postman: add scheme handler to desktop item.
Date: Wed, 15 Oct 2025 19:17:17 +0000
Message-ID: <452347.patch.90ce0fafeb55@nixpkgs.nixlore.dev>
In-Reply-To: <452347@nixpkgs.nixlore.dev>
References: <452347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452347/commits/90ce0fafeb55f7866b722d20ba530803b3828577
X-GitHub-Login: jcdickinson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the `x-scheme-handler/postman` to the Linux desktop item. Postman
needs this for anything related to login because those flows happen in
the browser. Also sets startup notification config based on the Postman
flatpak.
---
 pkgs/by-name/po/postman/linux.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/po/postman/linux.nix b/pkgs/by-name/po/postman/linux.nix
index 876a6a55f207..196ae0419a16 100644
--- a/pkgs/by-name/po/postman/linux.nix
+++ b/pkgs/by-name/po/postman/linux.nix
@@ -76,6 +76,9 @@ stdenv.mkDerivation {
       desktopName = "Postman";
       genericName = "Postman";
       categories = [ "Development" ];
+      mimeTypes = [ "x-scheme-handler/postman" ];
+      startupNotify = true;
+      startupWMClass = "postman";
     })
   ];
 
