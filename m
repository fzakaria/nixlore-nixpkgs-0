From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] wails3: init at 3.0.0-alpha2.117
Date: Mon, 22 Jun 2026 11:29:04 +0000
Message-ID: <534220.patch.26f4f2b5ba5d@nixpkgs.nixlore.dev>
In-Reply-To: <534220@nixpkgs.nixlore.dev>
References: <534220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534220/commits/26f4f2b5ba5db576d38797ca48508638d686ad88
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is ugly as sin, especially the dependency specification,
but still better than wails2, which tries to run outside of a nix-shell...

Currently using the exact version Netbird needs, we'll have to see what
happens when other packages start depending on this (hopefully they don't).
---
 pkgs/by-name/wa/wails3/package.nix | 46 ++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/wa/wails3/package.nix

diff --git a/pkgs/by-name/wa/wails3/package.nix b/pkgs/by-name/wa/wails3/package.nix
new file mode 100644
index 000000000000..117a9605a245
--- /dev/null
+++ b/pkgs/by-name/wa/wails3/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  pkg-config,
+  wrapGAppsHook4,
+  webkitgtk_6_0,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "wails3";
+  version = "3.0.0-alpha2.117";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "wailsapp";
+    repo = "wails";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-lGMY+xlhclf+1YWJHiZI8/VVOz8e5bCOAw4XUDzecNI=";
+  };
+
+  proxyVendor = true;
+  vendorHash = "sha256-HXUC9f8B+NA74I6wPf+VdqVpcyE+QoRaVWbYLQqOi1o=";
+
+  subPackages = [ "v3/cmd/wails3" ];
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ webkitgtk_6_0 ];
+
+  # Abuse propagation math a little bit, so when nativeBuildInputs = [ wails3 ],
+  # we also get nativeBuildInputs = [ pkg-config wrapGAppsHook4 ], buildInputs = [ webkitgtk_6_0 ].
+  propagatedBuildInputs = [
+    pkg-config
+    wrapGAppsHook4
+  ];
+  depsTargetTargetPropagated = [ webkitgtk_6_0 ];
+
+  meta = {
+    description = "Build desktop applications using Go & Web Technologies, v3 alpha";
+    homepage = "https://wails.io";
+    license = lib.licenses.mit;
+    mainProgram = "wails3";
+    platforms = lib.platforms.unix;
+  };
+})
