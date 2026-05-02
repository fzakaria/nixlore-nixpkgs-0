From: "Duane McKinney" <dmckinney@dabmi.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] remove webkit 4.0, not part of nix any longer
Date: Sat, 02 May 2026 14:34:47 +0000
Message-ID: <515887.patch.684e45a1d4fb@nixpkgs.nixlore.dev>
In-Reply-To: <515887@nixpkgs.nixlore.dev>
References: <515887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515887/commits/684e45a1d4fb6d6e06ad724e3817e882223c8f53
X-GitHub-Login: DewJunkie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/remote/citrix-workspace/generic.nix         | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/remote/citrix-workspace/generic.nix b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
index 6ad033c2da01..8300805117a6 100644
--- a/pkgs/applications/networking/remote/citrix-workspace/generic.nix
+++ b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
@@ -78,7 +78,6 @@
   xdpyinfo,
   libxcb,
   zlib,
-  webkitgtk_4_0,
   webkitgtk_4_1,
   networkmanager,
   libproxy,
@@ -221,7 +220,6 @@ stdenv.mkDerivation rec {
     libxmu
     libxtst
     zlib
-    webkitgtk_4_0
     webkitgtk_4_1
     networkmanager
     libproxy
@@ -348,7 +346,10 @@ stdenv.mkDerivation rec {
     ${lib.getExe perl} -0777 -pi -e 's{/usr/lib/x86_64-linux-gnu/webkit2gtk-4.0/injected-bundle/}{"\0" x length($&)}e' \
       $out/opt/citrix-icaclient/usr/lib/x86_64-linux-gnu/libwebkit2gtk-4.0.so.*
 
-    autoPatchelf -- "$out"
+    # WebKitGTK 4.0 was removed from Nixpkgs. Ignoring these missing libraries allows the
+    # build to succeed and the core Workspace app to work (e.g. via .ica files).
+    # However, features relying on the embedded browser (like SAML SSO) may crash at runtime.
+    autoPatchelf --ignore-missing libwebkit2gtk-4.0.so.37 libjavascriptcoregtk-4.0.so.18 -- "$out"
 
     $out/opt/citrix-icaclient/util/ctx_rehash
   '';
