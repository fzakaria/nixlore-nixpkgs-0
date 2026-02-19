From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxHeaders: move ARCH into env for structuredAttrs
Date: Thu, 19 Feb 2026 16:49:07 +0000
Message-ID: <492169.patch.98a863fc9b83@nixpkgs.nixlore.dev>
In-Reply-To: <492169@nixpkgs.nixlore.dev>
References: <492169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492169/commits/98a863fc9b8323080bf12b37f41d2dbe4b79561a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel-headers/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel-headers/default.nix b/pkgs/os-specific/linux/kernel-headers/default.nix
index 9c228e1f4f1e..cba9997b325e 100644
--- a/pkgs/os-specific/linux/kernel-headers/default.nix
+++ b/pkgs/os-specific/linux/kernel-headers/default.nix
@@ -49,7 +49,7 @@ let
       pname = "linux-headers";
       inherit version;
 
-      ARCH = stdenvNoCC.hostPlatform.linuxArch;
+      env.ARCH = stdenvNoCC.hostPlatform.linuxArch;
 
       strictDeps = true;
       enableParallelBuilding = true;
