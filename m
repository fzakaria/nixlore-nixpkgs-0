From: "r0chd" <oskarrochowiak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sessiond-backlight: init at 0.1.0
Date: Tue, 06 Oct 2026 00:50:45 +0000
Message-ID: <570685.patch.204c6c687f28@nixpkgs.nixlore.dev>
In-Reply-To: <570685@nixpkgs.nixlore.dev>
References: <570685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570685/commits/204c6c687f281eef310fbd8218f143bb46a38923
X-GitHub-Login: r0chd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/se/sessiond-backlight/package.nix | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/se/sessiond-backlight/package.nix

diff --git a/pkgs/by-name/se/sessiond-backlight/package.nix b/pkgs/by-name/se/sessiond-backlight/package.nix
new file mode 100644
index 000000000000..e2ee582b287f
--- /dev/null
+++ b/pkgs/by-name/se/sessiond-backlight/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  fetchFromTangled,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+  pname = "sessiond-backlight";
+  version = "0.1.0";
+
+  src = fetchFromTangled {
+    did = "did:plc:vj3bxta3i3cp26nn46yideoh";
+    tag = "${finalAttrs.pname}-v${finalAttrs.version}";
+    hash = "sha256-X2ePs10hjZNOcHAJuN4J5KeBQaW24E2jMRq0biNdY3E=";
+  };
+
+  cargoHash = "sha256-+ENVyHs4UFsN62rkIau1aXC2RmF3Mqtj6XWeR55rR8w=";
+
+  cargoBuildFlags = [
+    "--locked"
+    "-p"
+    "sessiond-backlight"
+  ];
+  cargoTestFlags = finalAttrs.cargoBuildFlags;
+
+  meta = {
+    description = "Backlight and LED brightness daemon for sessiond";
+    homepage = "https://tangled.org/r0chd.pl/sessiond";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.r0chd ];
+    platforms = lib.platforms.linux;
+    mainProgram = "sessiond-backlight";
+  };
+})
