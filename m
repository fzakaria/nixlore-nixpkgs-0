From: "AGNAB712" <133778639+AGNAB712@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchit-nzuum: init at 0-unstable-2026-08-12
Date: Sun, 23 Aug 2026 21:59:17 +0000
Message-ID: <555871.patch.862904ed2523@nixpkgs.nixlore.dev>
In-Reply-To: <555871@nixpkgs.nixlore.dev>
References: <555871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555871/commits/862904ed25233967e6999be14d46616208bb3548
X-GitHub-Login: AGNAB712
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix           |  6 +++
 pkgs/by-name/fe/fetchit-nzuum/package.nix | 60 +++++++++++++++++++++++
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/fe/fetchit-nzuum/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 28211810b4aa..2e6807c82ddf 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -873,6 +873,12 @@
     githubId = 1141462;
     name = "Vladyslav Pekker";
   };
+  agnab = {
+    name = "AGNAB";
+    github = "AGNAB712";
+    githubId = 133778639;
+    email = "agnab712@gmail.com";
+  };
   agustinmista = {
     email = "agustin@mista.me";
     github = "agustinmista";
diff --git a/pkgs/by-name/fe/fetchit-nzuum/package.nix b/pkgs/by-name/fe/fetchit-nzuum/package.nix
new file mode 100644
index 000000000000..1e8871f7ed85
--- /dev/null
+++ b/pkgs/by-name/fe/fetchit-nzuum/package.nix
@@ -0,0 +1,60 @@
+{
+  stdenv,
+  fetchFromCodeberg,
+  pkg-config,
+  lua5_4,
+  vulkan-tools,
+  pciutils,
+  mesa-demos,
+  makeWrapper,
+  lib,
+  gnugrep,
+}:
+
+stdenv.mkDerivation {
+  pname = "fetchit";
+  version = "0-unstable-2026-08-12";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Minimal system info fetcher written in C and configurable in lua";
+    homepage = "https://codeberg.org/nzuum/fetchit";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ agnab ];
+    platforms = lib.platforms.linux;
+    mainProgram = "fetchit";
+  };
+
+  src = fetchFromCodeberg {
+    owner = "nzuum";
+    repo = "fetchit";
+    rev = "da3f5cf58fb2807cf3ae2f2cf4cd65c18e685bd7";
+    hash = "sha256-gT+zfJjFxgZcXlCR3crD4QuZlrb5Z9psvdUtAYUTHEo=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+  ];
+  buildInputs = [
+    lua5_4
+  ];
+
+  installFlags = [
+    "PREFIX=$(out)"
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/fetchit \
+      --set PATH ${
+        lib.makeBinPath [
+          vulkan-tools
+          pciutils
+          mesa-demos
+          gnugrep
+        ]
+      }
+  '';
+}
