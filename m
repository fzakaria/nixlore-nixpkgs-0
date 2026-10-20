From: "different-error" <tundra.louse2584@eagereverest.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nordvpn: add libdrop dependency
Date: Tue, 20 Oct 2026 13:49:20 +0000
Message-ID: <576413.patch.ccc3f4984a5b@nixpkgs.nixlore.dev>
In-Reply-To: <576413@nixpkgs.nixlore.dev>
References: <576413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576413/commits/ccc3f4984a5bfd3adaa0b2ee3dfbc8d60c3715d6
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- build libdrop 9.0.0 from NordSecurity/libdrop

Assisted-by: Claude Code (Claude Sonnet 5)
---
 pkgs/by-name/no/nordvpn/libdrop/default.nix | 39 +++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/no/nordvpn/libdrop/default.nix

diff --git a/pkgs/by-name/no/nordvpn/libdrop/default.nix b/pkgs/by-name/no/nordvpn/libdrop/default.nix
new file mode 100644
index 000000000000..b8b684040816
--- /dev/null
+++ b/pkgs/by-name/no/nordvpn/libdrop/default.nix
@@ -0,0 +1,39 @@
+{
+  fetchFromGitHub,
+  lib,
+  rustPlatform,
+  sqlite,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "libdrop";
+  version = "9.0.0";
+
+  src = fetchFromGitHub {
+    owner = "NordSecurity";
+    repo = "libdrop";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SGS8RCfIM42wglKI2pBHRocuGkT/9TsyxC5ftexPZQ4=";
+  };
+
+  buildInputs = [ sqlite ];
+
+  cargoHash = "sha256-trRj485fa/ShsIx+oyjgR1GImCG5Zw0sZz0oHkZe4iU=";
+
+  doCheck = true;
+
+  env = {
+    LIBDROP_RELEASE_NAME = "v${finalAttrs.version}";
+  };
+
+  meta = {
+    description = "NordVPN's filesharing library.";
+    homepage = "https://github.com/NordSecurity/libdrop";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [
+      different-error
+      novalkun
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
