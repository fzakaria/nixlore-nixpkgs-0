From: "highghlow" <highghlow@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] samba: added mirrors
Date: Thu, 12 Nov 2026 12:34:16 +0000
Message-ID: <587172.patch.a5f26510c431@nixpkgs.nixlore.dev>
In-Reply-To: <587172@nixpkgs.nixlore.dev>
References: <587172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587172/commits/a5f26510c431f736288c87422ca64f76680be144
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/samba/4.x.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
index 87ac125f6c5e..ed98a76f7218 100644
--- a/pkgs/servers/samba/4.x.nix
+++ b/pkgs/servers/samba/4.x.nix
@@ -84,7 +84,11 @@ stdenv.mkDerivation (finalAttrs: {
   version = "4.25.1";
 
   src = fetchurl {
-    url = "https://download.samba.org/pub/samba/stable/samba-${finalAttrs.version}.tar.gz";
+    urls = [
+      "https://download.samba.org/pub/samba/stable/samba-${finalAttrs.version}.tar.gz"
+      "https://www.mirrorservice.org/sites/ftp.samba.org/stable/samba-${finalAttrs.version}.tar.gz"
+      "https://fossies.org/linux/misc/samba-${finalAttrs.version}.tar.gz"
+    ];
     hash = "sha256-fzZ1Rbymmqlol2KPgvDwTUtms7yzbLl4ubuVLEtMQo0=";
   };
 
