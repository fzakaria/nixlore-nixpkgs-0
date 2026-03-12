From: "YutaUra" <yuuta3594@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gati: init at 0.5.0
Date: Thu, 12 Mar 2026 04:31:53 +0000
Message-ID: <499145.patch.2eeee07fd498@nixpkgs.nixlore.dev>
In-Reply-To: <499145@nixpkgs.nixlore.dev>
References: <499145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499145/commits/2eeee07fd498855b12674cd1d5a16ed1ef93da12
X-GitHub-Login: YutaUra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/YutaUra/gati

A terminal tool for reviewing code, not writing it.
---
 pkgs/by-name/ga/gati/package.nix | 46 ++++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ga/gati/package.nix

diff --git a/pkgs/by-name/ga/gati/package.nix b/pkgs/by-name/ga/gati/package.nix
new file mode 100644
index 000000000000..5db5e3d41c64
--- /dev/null
+++ b/pkgs/by-name/ga/gati/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  cmake,
+  oniguruma,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "gati";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "YutaUra";
+    repo = "gati";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0zuu3bewFQ2ArlLxBRS6JMJPCyqZCOd/R+vCo9ZahvA=";
+  };
+
+  cargoHash = "sha256-uEukQsY57ZtShJhor4856zw+9lmBDkPn2kl6mjsBxIM=";
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+  ];
+
+  buildInputs = [ oniguruma ];
+
+  RUSTONIG_SYSTEM_LIBONIG = 1;
+
+  # cli_clipboard requires a display server, unavailable in the sandbox
+  checkFlags = [ "--skip=app::tests::export_sets_flash_message_on_success" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A terminal tool for reviewing code, not writing it";
+    homepage = "https://github.com/YutaUra/gati";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yutaura ];
+    mainProgram = "gati";
+    platforms = lib.platforms.unix;
+  };
+})
