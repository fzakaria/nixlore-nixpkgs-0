From: "Valyn Tyler" <git@valyntyler.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] toktop: init
Date: Mon, 22 Dec 2025 22:59:44 +0000
Message-ID: <473438.patch.b42fa8516e83@nixpkgs.nixlore.dev>
In-Reply-To: <473438@nixpkgs.nixlore.dev>
References: <473438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473438/commits/b42fa8516e83d11358bd0190f04763ccb589ba16
X-GitHub-Login: valyntyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/by-name/to/toktop/default.nix

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>

Update pkgs/by-name/to/toktop/default.nix

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>

Update pkgs/by-name/to/toktop/default.nix

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>

Update pkgs/by-name/to/toktop/default.nix

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>

Update pkgs/by-name/to/toktop/default.nix

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>

fix: apply suggestions

toktop: bump version

fmt: nixfmt

fix: rename default.nix

fix: sha256
---
 pkgs/by-name/to/toktop/package.nix | 32 ++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/to/toktop/package.nix

diff --git a/pkgs/by-name/to/toktop/package.nix b/pkgs/by-name/to/toktop/package.nix
new file mode 100644
index 000000000000..b3731fd3edf9
--- /dev/null
+++ b/pkgs/by-name/to/toktop/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "toktop";
+  version = "0.1.5";
+  src = fetchFromGitHub {
+    owner = "htin1";
+    hash = "sha256-WsOyLaVrfEoIIRThGfdwpAeFOODSjuhIaM2opn+Vlf0=";
+    repo = "toktop";
+    tag = "v${finalAttrs.version}";
+  };
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ openssl ];
+
+  env = {
+    OPENSSL_NO_VENDOR = 1;
+    PKG_CONFIG_PATH = "${lib.getDev openssl}/lib/pkgconfig";
+  };
+
+  cargoHash = "sha256-/0WDmw8T4Mz1yGSaddpmqdGlRrQXpo7UZhHmT+lMpMk=";
+  meta = {
+    description = "llm usage monitor in terminal";
+    homepage = "https://crates.io/crates/toktop";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ valyntyler ];
+  };
+})
