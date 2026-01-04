From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] badgemagic-rs: init at unstable-2025-07-15
Date: Sun, 04 Jan 2026 04:57:44 +0000
Message-ID: <476781.patch.3e5d10c572a1@nixpkgs.nixlore.dev>
In-Reply-To: <476781@nixpkgs.nixlore.dev>
References: <476781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476781/commits/3e5d10c572a164670d2edd4dc0aa0a93c1444b3b
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: qzylinra <225773816+qzylinra@users.noreply.github.com>
---
 pkgs/by-name/ba/badgemagic-rs/package.nix | 41 +++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/ba/badgemagic-rs/package.nix

diff --git a/pkgs/by-name/ba/badgemagic-rs/package.nix b/pkgs/by-name/ba/badgemagic-rs/package.nix
new file mode 100644
index 000000000000..40b18e765ed5
--- /dev/null
+++ b/pkgs/by-name/ba/badgemagic-rs/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  dbus,
+  systemdLibs,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "badgemagic-rs";
+  version = "0.1.0-unstable-2025-07-15";
+
+  src = fetchFromGitHub {
+    owner = "fossasia";
+    repo = "badgemagic-rs";
+    rev = "5d745ab8fda418204425f3df0e969a98bf479f2d";
+    hash = "sha256-IyPUPNbXkLNz/cuzVuzrD2iCE1ddeO3xkAOKhbrNU+k=";
+  };
+
+  cargoHash = "sha256-jT/pJLqdWGTpQFlnhuZo1FLqRQJWXCD2tuDB2AEyNPQ=";
+
+  buildFeatures = [ "cli" ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    dbus
+    systemdLibs
+  ];
+
+  meta = {
+    description = "Badge Magic in Rust";
+    homepage = "https://github.com/fossasia/badgemagic-rs";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ matthewcroughan ];
+    mainProgram = "badgemagic-rs";
+  };
+}
