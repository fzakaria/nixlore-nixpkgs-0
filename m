From: "Hadi Chokr" <hadichokr@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waydroid: install the systemd unit
Date: Fri, 16 Oct 2026 10:24:06 +0000
Message-ID: <574789.patch.96aed256d326@nixpkgs.nixlore.dev>
In-Reply-To: <574789@nixpkgs.nixlore.dev>
References: <574789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574789/commits/96aed256d326b6e01bfcdcf8e57a26d66c4af0a1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Its D-Bus service only names waydroid-container.service, which wasn't
installed, so starting waydroid over D-Bus failed outside of NixOS.
NixOS defines the unit itself and is unaffected.
---
 pkgs/by-name/wa/waydroid/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/waydroid/package.nix b/pkgs/by-name/wa/waydroid/package.nix
index f81daaa62de0..99e51c8a99fa 100644
--- a/pkgs/by-name/wa/waydroid/package.nix
+++ b/pkgs/by-name/wa/waydroid/package.nix
@@ -55,11 +55,16 @@ python3Packages.buildPythonApplication rec {
 
   installFlags = [
     "PREFIX=${placeholder "out"}"
-    "USE_SYSTEMD=0"
     "SYSCONFDIR=${placeholder "out"}/etc"
   ]
   ++ lib.optional withNftables "USE_NFTABLES=1";
 
+  # The D-Bus service names this unit, so it has to come along
+  postInstall = ''
+    substituteInPlace $out/lib/systemd/system/waydroid-container.service \
+      --replace-fail /usr/bin/waydroid $out/bin/waydroid
+  '';
+
   preFixup = ''
     makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
 
