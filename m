From: "Hadi Chokr" <hadichokr@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] waydroid: install the systemd unit
Date: Tue, 17 Nov 2026 09:58:02 +0000
Message-ID: <589436.patch.3bd942425d1d@nixpkgs.nixlore.dev>
In-Reply-To: <589436@nixpkgs.nixlore.dev>
References: <589436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589436/commits/3bd942425d1d85bfc402aadd8cf7634fde9c1e71
X-GitHub-Login: silver-zxy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Its D-Bus service only names waydroid-container.service, which wasn't
installed, so starting waydroid over D-Bus failed outside of NixOS.
NixOS defines the unit itself and is unaffected.

Signed-off-by: Hadi Chokr <hadichokr@icloud.com>
---
 pkgs/by-name/wa/waydroid/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/waydroid/package.nix b/pkgs/by-name/wa/waydroid/package.nix
index be2fae3d76dc..0c83d34055d1 100644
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
 
