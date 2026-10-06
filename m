From: "r0chd" <oskarrochowiak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sessiond-power: init at 0.1.0
Date: Tue, 06 Oct 2026 00:51:13 +0000
Message-ID: <570686.patch.36b406409b92@nixpkgs.nixlore.dev>
In-Reply-To: <570686@nixpkgs.nixlore.dev>
References: <570686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570686/commits/36b406409b92d984583250943fa015ba51df256d
X-GitHub-Login: r0chd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sessiond-power/package.nix | 44 ++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/se/sessiond-power/package.nix

diff --git a/pkgs/by-name/se/sessiond-power/package.nix b/pkgs/by-name/se/sessiond-power/package.nix
new file mode 100644
index 000000000000..e9d27feb6791
--- /dev/null
+++ b/pkgs/by-name/se/sessiond-power/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  fetchFromTangled,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+  pname = "sessiond-power";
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
+    "sessiond-power"
+    "-p"
+    "sessiond-rebootctl"
+    "-p"
+    "sessiond-poweroffctl"
+    "-p"
+    "sessiond-suspendctl"
+    "-p"
+    "sessiond-hibernatectl"
+    "-p"
+    "sessiond-hybrid-sleepctl"
+  ];
+  cargoTestFlags = finalAttrs.cargoBuildFlags;
+
+  meta = {
+    description = "Power management service";
+    homepage = "https://tangled.org/r0chd.pl/sessiond";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.r0chd ];
+    platforms = lib.platforms.linux;
+    mainProgram = "sessiond-power";
+  };
+})
