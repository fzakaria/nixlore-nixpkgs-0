From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.uv-build: make patch unconditional
Date: Fri, 30 Oct 2026 20:13:29 +0000
Message-ID: <581119.patch.ef69d043d5b7@nixpkgs.nixlore.dev>
In-Reply-To: <581119@nixpkgs.nixlore.dev>
References: <581119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581119/commits/ef69d043d5b7316cb41aed8031a47b898f76eb1a
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uv-build/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/uv-build/default.nix b/pkgs/development/python-modules/uv-build/default.nix
index be2a0d62ed01..472f8d383b59 100644
--- a/pkgs/development/python-modules/uv-build/default.nix
+++ b/pkgs/development/python-modules/uv-build/default.nix
@@ -25,7 +25,7 @@ buildPythonPackage (finalAttrs: {
 
   # Add the missing FIEMAP ioctl constants for loongarch64
   # https://github.com/sunfishcode/linux-raw-sys/pull/195
-  patches = lib.optionals stdenv.hostPlatform.isLoongArch64 [
+  patches = [
     (fetchurl {
       name = "loongarch64-fiemap.patch";
       url = "https://github.com/lcpu-club/loongarch-packages/raw/ebcc3b01e19f8c01eaaeae683b62ff1a3d607fff/uv/loongarch64-fiemap.patch";
