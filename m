From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/23] libglycin: Do not require /usr
Date: Sun, 18 Jan 2026 17:57:24 +0000
Message-ID: <481377.patch.67d6a2388bba@nixpkgs.nixlore.dev>
In-Reply-To: <481377@nixpkgs.nixlore.dev>
References: <481377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481377/commits/67d6a2388bba8f680ea7370fd70d933749b69240
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When we try to run `glycin-loaders` tests in Nix build sandbox,
they would fail because the build sandbox lacks `/usr`.

Let’s update our setup hook to patch the crate to have mounting `/usr` fail gracefully.

This was proposed upstream and rejected:
https://gitlab.gnome.org/GNOME/glycin/-/merge_requests/348
---
 pkgs/by-name/li/libglycin/patch-vendor-hook.sh | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/libglycin/patch-vendor-hook.sh b/pkgs/by-name/li/libglycin/patch-vendor-hook.sh
index 1ba389614f2e..9cc9f2b172e5 100644
--- a/pkgs/by-name/li/libglycin/patch-vendor-hook.sh
+++ b/pkgs/by-name/li/libglycin/patch-vendor-hook.sh
@@ -24,6 +24,11 @@ libglycinPatchVendorHook() {
   fi
   echo "patching glycin crate at '$glycinPath'"
 
+  # Allow use in non-FHS environments like tests in Nix build sandbox.
+  substituteInPlace "$glycinPath/src/sandbox.rs" \
+    --replace-fail '"--ro-bind",
+            "/usr",' '"--ro-bind-try", "/usr",'
+
   substituteInPlace "$glycinPath/src/sandbox.rs" \
     --replace-fail '"bwrap"' '"@bwrap@"'
 
