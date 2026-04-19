From: "Tip ten Brink" <75669206+tiptenbrink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fnox: init at 1.20.0
Date: Sun, 19 Apr 2026 17:02:05 +0000
Message-ID: <511494.patch.0cad835b0178@nixpkgs.nixlore.dev>
In-Reply-To: <511494@nixpkgs.nixlore.dev>
References: <511494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511494/commits/0cad835b0178a71d5e6020b50be14f6f2da02fa6
X-GitHub-Login: tiptenbrink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fn/fnox/package.nix | 46 ++++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/fn/fnox/package.nix

diff --git a/pkgs/by-name/fn/fnox/package.nix b/pkgs/by-name/fn/fnox/package.nix
new file mode 100644
index 000000000000..980fbad11216
--- /dev/null
+++ b/pkgs/by-name/fn/fnox/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  perl,
+  pkg-config,
+  testers,
+  udev,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+  pname = "fnox";
+  version = "1.20.0";
+
+  src = fetchFromGitHub {
+    owner = "jdx";
+    repo = "fnox";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8LNMJEZNUlwpPT674/6SfR5dmFRALDI6X1WLKeaJ06M=";
+  };
+
+  cargoHash = "sha256-SoQseyrRqvq/XRmd/HhMX8r42pyn4Ncw6r9G4596bGc=";
+
+  nativeBuildInputs = [
+    perl
+    pkg-config
+  ];
+
+  buildInputs = [ udev ];
+
+  passthru.tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
+
+  checkFlags = [
+    # requires a D-Bus session unavailable in the sandbox
+    "--skip=providers::keychain::tests::test_keychain_set_and_get"
+  ];
+
+  meta = {
+    description = "Flexible secret management tool supporting multiple providers and encryption methods";
+    homepage = "https://github.com/jdx/fnox";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tiptenbrink ];
+    platforms = lib.platforms.linux;
+  };
+})
