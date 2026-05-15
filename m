From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wl-proxy: init at 0.1.4
Date: Fri, 15 May 2026 05:13:31 +0000
Message-ID: <520318.patch.476611d79c5d@nixpkgs.nixlore.dev>
In-Reply-To: <520318@nixpkgs.nixlore.dev>
References: <520318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520318/commits/476611d79c5de719dbdd207265a190d3cc4bd3b3
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wl-proxy/package.nix | 72 ++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/wl/wl-proxy/package.nix

diff --git a/pkgs/by-name/wl/wl-proxy/package.nix b/pkgs/by-name/wl/wl-proxy/package.nix
new file mode 100644
index 000000000000..0a388d53506e
--- /dev/null
+++ b/pkgs/by-name/wl/wl-proxy/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+  nix-update-script,
+  libdrm,
+  sqlite,
+}:
+let
+  bins = [
+    "log-dmabuf-feedback"
+    "window-to-tray"
+    "wl-cm-filter"
+    "wl-format-filter"
+    "wl-paper"
+    "wl-veil"
+  ];
+  cargoFlags = lib.concatMap (b: [
+    "--bin"
+    b
+  ]) bins;
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "wl-proxy";
+  version = "0.1.4";
+
+  src = fetchFromGitHub {
+    owner = "mahkoh";
+    repo = "wl-proxy";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-WcJDOXpBPU8EIPMca96Yl9CUmMh7juRfkEjftVpQdRo=";
+  };
+
+  cargoHash = "sha256-nGzobdVDz+bhev1PrvopMIDTdHuHu1RAVegc/xglnGU=";
+
+  cargoBuildFlags = cargoFlags;
+
+  buildInputs = [ libdrm ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) (
+    lib.concatMapStringsSep "\n" (b: ''
+      installShellCompletion --cmd ${b} \
+        --bash <($out/bin/${b} --generate-completion bash) \
+        --zsh <($out/bin/${b} --generate-completion zsh) \
+        --fish <($out/bin/${b} --generate-completion fish)
+    '') bins
+  );
+
+  cargoCheckFlags = cargoFlags;
+
+  checkInputs = [ sqlite ];
+
+  preCheck = ''
+    export XDG_RUNTIME_DIR=$(mktemp -d)
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Wayland connection proxy";
+    homepage = "https://github.com/mahkoh/wl-proxy";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ higherorderlogic ];
+    platforms = lib.platforms.linux;
+  };
+})
