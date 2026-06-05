From: "Simon" <175155691+Simon-Weij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wails3: init at 3.0.0-alpha2.106
Date: Fri, 05 Jun 2026 17:38:34 +0000
Message-ID: <528511.patch.6fe623bd25d7@nixpkgs.nixlore.dev>
In-Reply-To: <528511@nixpkgs.nixlore.dev>
References: <528511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528511/commits/6fe623bd25d72addbbae6b6503371a6909d19d6a
X-GitHub-Login: inomish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wails3/package.nix | 47 ++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/wa/wails3/package.nix

diff --git a/pkgs/by-name/wa/wails3/package.nix b/pkgs/by-name/wa/wails3/package.nix
new file mode 100644
index 000000000000..68a48b3dcee7
--- /dev/null
+++ b/pkgs/by-name/wa/wails3/package.nix
@@ -0,0 +1,47 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  webkitgtk_6_0,
+  pkg-config,
+  lib,
+}:
+buildGoModule (finalAttrs: {
+  pname = "wails3";
+  version = "3.0.0-alpha2.106";
+
+  src = fetchFromGitHub {
+    owner = "wailsapp";
+    repo = "wails";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-tSX6HVkjtZ+XLVfkPedaF1K8JSqbLl+5si+86fEjZrA=";
+  };
+
+  vendorHash = "sha256-W6H9mviQdTVPfG+r4M1tNWaVP5JChY5/rLAv8kXG8rI=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    webkitgtk_6_0
+  ];
+
+  subPackages = [ "cmd/wails3" ];
+
+  proxyVendor = true;
+
+  env.GOWORK = "off";
+
+  __structuredAttrs = true;
+
+  sourceRoot = "${finalAttrs.src.name}/v3";
+
+  meta = {
+    description = "Build desktop applications using Go & Web Technologies";
+    homepage = "https://wails.io";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Simon-Weij ];
+    mainProgram = "wails3";
+    platforms = lib.platforms.linux;
+  };
+})
