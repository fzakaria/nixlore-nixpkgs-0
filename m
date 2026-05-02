From: "Duane McKinney" <dmckinney@dabmi.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] fix autoPatchelfIgnoreMissingDeps
Date: Sat, 02 May 2026 14:34:48 +0000
Message-ID: <515887.patch.2b9db7b8d9a6@nixpkgs.nixlore.dev>
In-Reply-To: <515887@nixpkgs.nixlore.dev>
References: <515887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515887/commits/2b9db7b8d9a6237d8502daf720a39bd7127a683b
X-GitHub-Login: DewJunkie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/remote/citrix-workspace/generic.nix         | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/remote/citrix-workspace/generic.nix b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
index 8300805117a6..87ae95a228b9 100644
--- a/pkgs/applications/networking/remote/citrix-workspace/generic.nix
+++ b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
@@ -341,6 +341,11 @@ stdenv.mkDerivation rec {
   # Make sure that `autoPatchelfHook` is executed before
   # running `ctx_rehash`.
   dontAutoPatchelf = true;
+
+  autoPatchelfIgnoreMissingDeps = [
+    "libwebkit2gtk-4.0.so.37"
+    "libjavascriptcoregtk-4.0.so.18"
+  ];
   # Null out hardcoded webkit bundle path so it falls back to LD_LIBRARY_PATH
   postFixup = ''
     ${lib.getExe perl} -0777 -pi -e 's{/usr/lib/x86_64-linux-gnu/webkit2gtk-4.0/injected-bundle/}{"\0" x length($&)}e' \
@@ -349,7 +354,7 @@ stdenv.mkDerivation rec {
     # WebKitGTK 4.0 was removed from Nixpkgs. Ignoring these missing libraries allows the
     # build to succeed and the core Workspace app to work (e.g. via .ica files).
     # However, features relying on the embedded browser (like SAML SSO) may crash at runtime.
-    autoPatchelf --ignore-missing libwebkit2gtk-4.0.so.37 libjavascriptcoregtk-4.0.so.18 -- "$out"
+    autoPatchelf "$out"
 
     $out/opt/citrix-icaclient/util/ctx_rehash
   '';
