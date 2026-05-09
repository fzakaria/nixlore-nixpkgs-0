From: "Fazzi" <faaris.ansari@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] still: init at 0.0.9
Date: Sat, 09 May 2026 14:48:49 +0000
Message-ID: <518410.patch.8407ffe708bf@nixpkgs.nixlore.dev>
In-Reply-To: <518410@nixpkgs.nixlore.dev>
References: <518410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518410/commits/8407ffe708bfd9a83e6bbd0e8caf74559cd3a110
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/still/package.nix | 57 +++++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/st/still/package.nix

diff --git a/pkgs/by-name/st/still/package.nix b/pkgs/by-name/st/still/package.nix
new file mode 100644
index 000000000000..f0459249b1d0
--- /dev/null
+++ b/pkgs/by-name/st/still/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  meson,
+  ninja,
+  pkg-config,
+  scdoc,
+  wayland,
+  wayland-protocols,
+  pixman,
+  wayland-scanner,
+  nix-update-script,
+  fetchFromGitHub,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "still";
+  version = "0.0.9";
+
+  src = fetchFromGitHub {
+    owner = "faergeek";
+    repo = "still";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bZo4SvBB5pSdvwxuE3+A2iz1um1kSZQ62chR0lOjpj8=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    scdoc
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    pixman
+    wayland
+    wayland-protocols
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  postInstall = ''
+    install -Dm644 $src/LICENSE $out/share/licenses/still/LICENSE
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Freeze the screen of a Wayland compositor until a provided command exits";
+    homepage = "https://github.com/faergeek/still";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    mainProgram = "still";
+    maintainers = [ lib.maintainers.fazzi ];
+  };
+})
