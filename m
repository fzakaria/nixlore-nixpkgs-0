From: "Lee Bousfield" <ljbousfield@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] roccat-tools: fix build
Date: Sat, 15 Nov 2025 23:23:04 +0000
Message-ID: <462076.patch.c6ccde4031c2@nixpkgs.nixlore.dev>
In-Reply-To: <462076@nixpkgs.nixlore.dev>
References: <462076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462076/commits/c6ccde4031c2e6b85a48de1b2c2b1f410e5237e5
X-GitHub-Login: PlasmaPower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CMake 4 has new version requirements, and udev was complaining about
bash substitutions it was trying to parse.
---
 pkgs/by-name/ro/roccat-tools/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/roccat-tools/package.nix b/pkgs/by-name/ro/roccat-tools/package.nix
index 35e2a6003faf..959637eff371 100644
--- a/pkgs/by-name/ro/roccat-tools/package.nix
+++ b/pkgs/by-name/ro/roccat-tools/package.nix
@@ -37,7 +37,11 @@ stdenv.mkDerivation rec {
     substituteInPlace udev/90-roccat-kone.rules \
       --replace "/bin/sh" "${runtimeShell}" \
       --replace "/sbin/modprobe" "${kmod}/bin/modprobe" \
-      --replace "/bin/echo" "${coreutils}/bin/echo"
+      --replace "/bin/echo" "${coreutils}/bin/echo" \
+      --replace '$' '$$' # fix bash variables interpreted as udev substitutions
+
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "CMAKE_MINIMUM_REQUIRED(VERSION 2.8.12)" "CMAKE_MINIMUM_REQUIRED(VERSION 3.10)"
   '';
 
   nativeBuildInputs = [
