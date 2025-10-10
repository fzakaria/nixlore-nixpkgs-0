From: "Andrew Zah" <zah@andrewzah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] legendsbrowser2: init at 2.0.10
Date: Fri, 10 Oct 2025 09:57:50 +0000
Message-ID: <450632.patch.0c594d355cba@nixpkgs.nixlore.dev>
In-Reply-To: <450632@nixpkgs.nixlore.dev>
References: <450632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450632/commits/0c594d355cba053efc1323814a373d59457f0ff0
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* LegendsBrowser2 supports Dwarf Fortress v0.47.
---
 pkgs/by-name/le/legendsbrowser2/package.nix | 45 +++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/le/legendsbrowser2/package.nix

diff --git a/pkgs/by-name/le/legendsbrowser2/package.nix b/pkgs/by-name/le/legendsbrowser2/package.nix
new file mode 100644
index 000000000000..0b07da2b302f
--- /dev/null
+++ b/pkgs/by-name/le/legendsbrowser2/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  nix-update-script,
+}:
+buildGoModule (finalAttrs: {
+  pname = "legendsbrowser2";
+  version = "2.0.10";
+
+  sourceRoot = "source/backend";
+  src = fetchFromGitHub {
+    owner = "robertjanetzko";
+    repo = "LegendsBrowser2";
+    tag = finalAttrs.version;
+    hash = "sha256-wttBw3AKHkPCgoxnaxI8IZSPuw2xLoCK/9joAYFWPM8=";
+  };
+  vendorHash = "sha256-W7hc+U+rJZgXzcYoUHTG29j2xvJ/xTbBgDaiO7CVGnk=";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    install -m 0755 $GOPATH/bin/backend $out/bin/legendsbrowser2
+
+    runHook postInstall
+  '';
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.Version=${finalAttrs.version}"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Multi-platform, open source, legends viewer for dwarf fortress 0.47 written in go";
+    homepage = "https://github.com/robertjanetzko/LegendsBrowser2";
+    changelog = "https://github.com/robertjanetzko/LegendsBrowser2/releases/tag/${finalAttrs.version}";
+    mainProgram = "legendsbrowser2";
+    maintainers = [ lib.maintainers.andrewzah ];
+    license = lib.licenses.mit;
+  };
+})
