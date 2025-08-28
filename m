From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xorg.libXpresent: add dev output
Date: Thu, 28 Aug 2025 00:43:05 +0000
Message-ID: <437732.patch.c21e95841f79@nixpkgs.nixlore.dev>
In-Reply-To: <437732@nixpkgs.nixlore.dev>
References: <437732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437732/commits/c21e95841f7989409f0d19fbdae4d0035a00583c
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/x11/xorg/overrides.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index eac49140c19f..e02736bbb852 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -446,6 +446,10 @@ self: super:
   });
 
   libXpresent = super.libXpresent.overrideAttrs (attrs: {
+    outputs = [
+      "out"
+      "dev"
+    ]; # mainly to avoid propagation
     buildInputs = attrs.buildInputs ++ [
       xorg.libXext
       xorg.libXfixes
