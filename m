From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blink1-tool: fix build
Date: Thu, 07 May 2026 06:25:43 +0000
Message-ID: <517556.patch.7f750b758134@nixpkgs.nixlore.dev>
In-Reply-To: <517556@nixpkgs.nixlore.dev>
References: <517556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517556/commits/7f750b758134f7a4d1a7f73d71fbc8557906ea44
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blink1-tool/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bl/blink1-tool/package.nix b/pkgs/by-name/bl/blink1-tool/package.nix
index e619acc3689e..a039cb325f3f 100644
--- a/pkgs/by-name/bl/blink1-tool/package.nix
+++ b/pkgs/by-name/bl/blink1-tool/package.nix
@@ -27,6 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [ libusb1 ];
 
   makeFlags = [
+    "GIT_TAG_RAW=v${finalAttrs.version}"
     "GIT_TAG=v${finalAttrs.version}"
     "USBLIB_TYPE=HIDAPI"
     "HIDAPI_TYPE=LIBUSB"
