From: "peigongdsd" <peigong2013@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autoupnp: init at 0.5.1
Date: Tue, 21 Oct 2025 13:47:13 +0000
Message-ID: <454205.patch.980873322d12@nixpkgs.nixlore.dev>
In-Reply-To: <454205@nixpkgs.nixlore.dev>
References: <454205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454205/commits/980873322d12c04f088515747c49e493a5f2b1d9
X-GitHub-Login: peigongdsd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autoupnp/package.nix | 56 ++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/au/autoupnp/package.nix

diff --git a/pkgs/by-name/au/autoupnp/package.nix b/pkgs/by-name/au/autoupnp/package.nix
new file mode 100644
index 000000000000..be44abcdcc5b
--- /dev/null
+++ b/pkgs/by-name/au/autoupnp/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  miniupnpc,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "autoupnp";
+  version = "0.5.1";
+
+  src = fetchFromGitHub {
+    owner = "projg2";
+    repo = "autoupnp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-QGFgHV5qF53YLXbg2chf/HeMf/rGAAg8A0TrXUEX9hU=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+  buildInputs = [ miniupnpc ];
+
+  mesonFlags = [ "-Dlibnotify=disabled" ];
+
+  doCheck = true;
+
+  postInstall = ''
+    # 1) patch shebangs in installed scripts
+    patchShebangs "$out/bin"
+
+    # 2) teach the wrapper to LD_PRELOAD the absolute .so path
+    #    Only change the line that actually appends to LD_PRELOAD.
+    substituteInPlace "$out/bin/autoupnp" \
+      --replace-fail "set -- libautoupnp.so" "set -- $out/lib/libautoupnp.so"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Automatic UPnP/NAT-PMP port forwarder via LD_PRELOAD wrapper";
+    homepage = "https://github.com/projg2/autoupnp";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    mainProgram = "autoupnp";
+    maintainers = with lib.maintainers; [ peigongdsd ];
+  };
+})
