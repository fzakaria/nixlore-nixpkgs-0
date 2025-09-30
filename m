From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@cachix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redland-wayland: init at 0.1.0
Date: Tue, 30 Sep 2025 00:06:11 +0000
Message-ID: <447349.patch.983ae777414d@nixpkgs.nixlore.dev>
In-Reply-To: <447349@nixpkgs.nixlore.dev>
References: <447349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447349/commits/983ae777414d3cbd8ebb08cb8227c8c30747cb9d
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redland-wayland/package.nix | 41 +++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/re/redland-wayland/package.nix

diff --git a/pkgs/by-name/re/redland-wayland/package.nix b/pkgs/by-name/re/redland-wayland/package.nix
new file mode 100644
index 000000000000..d2ee300f496d
--- /dev/null
+++ b/pkgs/by-name/re/redland-wayland/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  wayland,
+}:
+
+let
+  version = "0.1.0";
+in
+rustPlatform.buildRustPackage {
+  pname = "redland-wayland";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "domenkozar";
+    repo = "redland";
+    tag = "v${version}";
+    hash = "sha256-iZtRpxloZzneAQ6+5cW0x1E7Qbx/8i9PqkpOHbCZ4Qk=";
+  };
+
+  cargoHash = "sha256-eE+0wvh2g7t3VhqLxQiQ4tu8oSv8w4HIIzRFAf2kxlc=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    wayland
+  ];
+
+  meta = {
+    description = "Wayland screen color temperature adjuster with automatic day/night cycle support";
+    homepage = "https://github.com/domenkozar/redland";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ domenkozar ];
+    mainProgram = "redland";
+    platforms = lib.platforms.linux;
+  };
+}
