From: "Martin Fischer" <martin@push-f.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oxdraw: init at 0.2.0
Date: Sat, 03 Jan 2026 09:49:35 +0000
Message-ID: <476544.patch.a3b4710a3860@nixpkgs.nixlore.dev>
In-Reply-To: <476544@nixpkgs.nixlore.dev>
References: <476544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476544/commits/a3b4710a3860432e1117f1271760c13278822cbe
X-GitHub-Login: not-my-profile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/RohanAdwankar/oxdraw/releases/tag/v0.2.0
---
 pkgs/by-name/ox/oxdraw/package.nix | 42 ++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ox/oxdraw/package.nix

diff --git a/pkgs/by-name/ox/oxdraw/package.nix b/pkgs/by-name/ox/oxdraw/package.nix
new file mode 100644
index 000000000000..a115939a4423
--- /dev/null
+++ b/pkgs/by-name/ox/oxdraw/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  fetchCrate,
+  rustPlatform,
+  pkg-config,
+  makeWrapper,
+  openssl,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "oxdraw";
+  version = "0.2.0";
+  src = fetchCrate {
+    inherit pname version;
+    hash = "sha256-Gcnh3VdcET2BV2LZb/KAn6gjdgdWoyFy0ORogHpWOBs=";
+  };
+  cargoHash = "sha256-YedNESkXKbfl7FWea7VpDR+59b9WLtZ7GNcyJ7D9yPg=";
+  cargoBuildFlags = [ "--bin oxdraw" ]; # Don't build library.
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  # Setting OXDRAW_WEB_DIST here because buildRustPackage doesn't support build.rs.
+  postInstall = ''
+    wrapProgram $out/bin/oxdraw \
+      --set OXDRAW_WEB_DIST "${src}/frontend/out"
+  '';
+
+  meta = {
+    description = "Mermaid diagram tool with draggable editing";
+    homepage = "https://github.com/RohanAdwankar/oxdraw";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ push_f ];
+    mainProgram = "oxdraw";
+  };
+}
