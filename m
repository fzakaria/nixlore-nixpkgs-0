From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parla: init at 0.5.6
Date: Mon, 22 Jun 2026 19:17:26 +0000
Message-ID: <534349.patch.3e3cbaecb4e3@nixpkgs.nixlore.dev>
In-Reply-To: <534349@nixpkgs.nixlore.dev>
References: <534349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534349/commits/3e3cbaecb4e3bee803b1a7123000a43df316186c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parla/package.nix | 59 +++++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/pa/parla/package.nix

diff --git a/pkgs/by-name/pa/parla/package.nix b/pkgs/by-name/pa/parla/package.nix
new file mode 100644
index 000000000000..e8c7fb906534
--- /dev/null
+++ b/pkgs/by-name/pa/parla/package.nix
@@ -0,0 +1,59 @@
+{
+  deltachat-rpc-server,
+  fetchFromGitHub,
+  glib,
+  gtk4,
+  json-glib,
+  lib,
+  libadwaita,
+  meson,
+  ninja,
+  nix-update-script,
+  pkg-config,
+  stdenv,
+  vala,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "parla";
+  version = "0.5.6";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "trufae";
+    repo = "parla";
+    tag = finalAttrs.version;
+    hash = "sha256-ZCIEjpsGh4WjzTRapoUoZTt5ld4K/SranfLIUWM0htk=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    vala
+  ];
+
+  mesonFlags = [
+    "-Drpc_server_path=${lib.getExe deltachat-rpc-server}"
+  ];
+
+  buildInputs = [
+    glib
+    gtk4
+    json-glib
+    libadwaita
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/trufae/parla/releases/tag/${finalAttrs.src.tag}";
+    description = "Native Gnome DeltaChat client";
+    homepage = "https://github.com/trufae/parla";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "parla";
+    maintainers = [ lib.maintainers.dotlambda ];
+    platforms = lib.platforms.linux;
+  };
+})
