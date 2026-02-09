From: "Myles Wirth" <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thruster: init at 0.1.19
Date: Mon, 09 Feb 2026 00:36:25 +0000
Message-ID: <488532.patch.df7b0bc985d5@nixpkgs.nixlore.dev>
In-Reply-To: <488532@nixpkgs.nixlore.dev>
References: <488532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488532/commits/df7b0bc985d51a27766aa275cafe77095c93ee4f
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thruster/package.nix | 37 ++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/th/thruster/package.nix

diff --git a/pkgs/by-name/th/thruster/package.nix b/pkgs/by-name/th/thruster/package.nix
new file mode 100644
index 000000000000..85aeda33fb94
--- /dev/null
+++ b/pkgs/by-name/th/thruster/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildGo126Module,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGo126Module (finalAttrs: {
+  pname = "thruster";
+  version = "0.1.19";
+
+  src = fetchFromGitHub {
+    owner = "basecamp";
+    repo = "thruster";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Bavw7w/3AWRqiMVGpsazmVOIGcqkZPAWVBOQRRlnaS0=";
+  };
+
+  vendorHash = "sha256-i5u1quR5V0ceFwRDW0Vym+9/dFUwzp9Wc1JrM0KGgY8=";
+
+  subPackages = [ "cmd/thrust" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Zero-config HTTP/2 proxy for Rails applications";
+    homepage = "https://github.com/basecamp/thruster";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ philocalyst ];
+    mainProgram = "thrust";
+  };
+})
