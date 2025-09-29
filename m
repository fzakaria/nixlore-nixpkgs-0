From: "Ryan Butler" <thebutlah@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oscgoesbrrr: init at 1.42.0
Date: Mon, 29 Sep 2025 03:29:24 +0000
Message-ID: <447061.patch.c0dc8b495e5d@nixpkgs.nixlore.dev>
In-Reply-To: <447061@nixpkgs.nixlore.dev>
References: <447061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447061/commits/c0dc8b495e5d0cbb78977fe446e98389466eb96e
X-GitHub-Login: TheButlah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Abigail Freeman <abby@abby.cafe>
---
 pkgs/by-name/os/oscgoesbrrr/package.nix | 36 +++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/os/oscgoesbrrr/package.nix

diff --git a/pkgs/by-name/os/oscgoesbrrr/package.nix b/pkgs/by-name/os/oscgoesbrrr/package.nix
new file mode 100644
index 000000000000..8ff792d220fe
--- /dev/null
+++ b/pkgs/by-name/os/oscgoesbrrr/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  electron,
+}:
+buildNpmPackage (finalAttrs: {
+  pname = "oscgoesbrrr";
+  version = "1.42.0";
+  src = fetchFromGitHub {
+    owner = "OscToys";
+    repo = "OscGoesBrrr";
+    tag = "release/${finalAttrs.version}";
+    hash = "sha256-KRx8rMsQFU7dYmjO/JCjkUp2JheTkQ8sUT56Q0Q+p8E=";
+  };
+  npmDepsHash = "sha256-HObRprVAnJWSay8x7+Apkp0sKx1CpnjIB1ze4xks/Lo=";
+
+  env = {
+    ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
+  };
+
+  postInstall = ''
+    makeWrapper ${lib.getExe electron} $out/bin/OscGoesBrrr \
+      --add-flags $out/lib/node_modules/OscGoesBrrr \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
+  '';
+
+  meta = {
+    description = "Make haptics in real life go BRRR from VRChat";
+    downloadPage = "https://github.com/OscToys/OscGoesBrrr";
+    homepage = "https://osc.toys";
+    license = lib.licenses.cc-by-nc-sa-40;
+    maintainers = with lib.maintainers; [ TheButlah ];
+    mainProgram = "OscGoesBrrr";
+  };
+})
