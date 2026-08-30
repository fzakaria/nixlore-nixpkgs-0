From: "Andrew Benbow" <andrew.benbow@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terminus: init at 4.3.3
Date: Sun, 30 Aug 2026 21:56:50 +0000
Message-ID: <558174.patch.69c87ff645e9@nixpkgs.nixlore.dev>
In-Reply-To: <558174@nixpkgs.nixlore.dev>
References: <558174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558174/commits/69c87ff645e9605b4bbaef449ba16badad850c88
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terminus/package.nix | 31 ++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/te/terminus/package.nix

diff --git a/pkgs/by-name/te/terminus/package.nix b/pkgs/by-name/te/terminus/package.nix
new file mode 100644
index 000000000000..99ab14ae183e
--- /dev/null
+++ b/pkgs/by-name/te/terminus/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  fetchFromGitHub,
+  php,
+}:
+php.buildComposerProject2 (finalAttrs: {
+  __structuredAttrs = true;
+  strictDeps = true;
+  pname = "terminus";
+  version = "4.3.3";
+
+  src = fetchFromGitHub {
+    owner = "pantheon-systems";
+    repo = "terminus";
+    tag = finalAttrs.version;
+    hash = "sha256-3+bNCHOkWqw2a2ZteIRpPNkZ1e/zttPPhA2QRLuvYzE=";
+  };
+
+  vendorHash = "sha256-rMzUiL3UO2RYZ8Rzu5war6iIBwdGBV+BvM75ygrRJHA=";
+
+  meta = {
+    description = "Standalone utility for performing operations on the Pantheon Platform";
+    homepage = "https://github.com/pantheon-systems/terminus";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      OulipianSummer
+    ];
+    platforms = php.meta.platforms;
+    mainProgram = "terminus";
+  };
+})
