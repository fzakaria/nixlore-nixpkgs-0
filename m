From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] libfido2: fix cygwin build
Date: Tue, 30 Sep 2025 16:23:45 +0000
Message-ID: <447520.patch.6c73a7903dce@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/6c73a7903dce72b02d69f94b3df67df8e147ea98
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libfido2/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/li/libfido2/package.nix b/pkgs/by-name/li/libfido2/package.nix
index 710960b91fb7..7bc949e72f32 100644
--- a/pkgs/by-name/li/libfido2/package.nix
+++ b/pkgs/by-name/li/libfido2/package.nix
@@ -71,6 +71,12 @@ stdenv.mkDerivation rec {
   # causes possible redefinition of _FORTIFY_SOURCE?
   hardeningDisable = [ "fortify3" ];
 
+  allowedImpureDLLs = [
+    "HID.DLL"
+    "SETUPAPI.dll"
+    "USER32.dll"
+  ];
+
   meta = {
     description = ''
       Provides library functionality for FIDO 2.0, including communication with a device over USB.
