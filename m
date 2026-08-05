From: "Luna Simons" <luna@bddvlpr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obah: init at 0.1.1
Date: Wed, 05 Aug 2026 11:44:30 +0000
Message-ID: <549504.patch.a46a1834efc7@nixpkgs.nixlore.dev>
In-Reply-To: <549504@nixpkgs.nixlore.dev>
References: <549504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549504/commits/a46a1834efc75f1a27ae90d5dc6868e809b23f1a
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obah/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/ob/obah/package.nix

diff --git a/pkgs/by-name/ob/obah/package.nix b/pkgs/by-name/ob/obah/package.nix
new file mode 100644
index 000000000000..d43b9e4998f4
--- /dev/null
+++ b/pkgs/by-name/ob/obah/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "obah";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "galister";
+    repo = "obah";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-s4YvyNm/XBiRQc2WQqkrHun2+vn4vXf1Okzw040gtsc=";
+  };
+
+  cargoHash = "sha256-o71CVr5Zr2ZGzRfJbqXxGMX8HZbOW0Cyf6mk2isUHEs=";
+  cargoDepsName = finalAttrs.pname;
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "OpenVR bindings TUI for xrizer, VapoR and OpenComposite";
+    homepage = "https://github.com/galister/obah";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bddvlpr ];
+    mainProgram = "obah";
+  };
+})
