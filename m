From: "lzcunt" <lzcunt@rawr.fun>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbsd.sys-headers: Fix dangling symlink
Date: Wed, 15 Oct 2025 23:10:49 +0000
Message-ID: <452405.patch.000869995e5e@nixpkgs.nixlore.dev>
In-Reply-To: <452405@nixpkgs.nixlore.dev>
References: <452405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452405/commits/000869995e5e80069aa5e8ebb3400d92b4ee902f
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/netbsd/pkgs/sys/base.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/sys/base.nix b/pkgs/os-specific/bsd/netbsd/pkgs/sys/base.nix
index 8852075d14fd..c0fd72318bd9 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/sys/base.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/sys/base.nix
@@ -81,6 +81,13 @@
     cp arch/$MACHINE/compile/$CONFIG/netbsd $out
   '';
 
+  postIncludes = ''
+    install $BSDSRCDIR/lib/libossaudio/soundcard.h $out/include/soundcard.h
+  '';
+
   meta.platforms = lib.platforms.netbsd;
-  extraPaths = [ "common" ];
+  extraPaths = [
+    "common"
+    "lib/libossaudio"
+  ];
 }
