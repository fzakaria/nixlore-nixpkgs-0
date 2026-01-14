From: "Juan Lago" <juan@leadsupply.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] humanshell: init at 1.0.3
Date: Wed, 14 Jan 2026 09:46:19 +0000
Message-ID: <479987.patch.d4a9b33e1101@nixpkgs.nixlore.dev>
In-Reply-To: <479987@nixpkgs.nixlore.dev>
References: <479987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479987/commits/d4a9b33e1101a0392ee1ff6d29ca314dc814411f
X-GitHub-Login: juanparati
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/humanshell/package.nix | 32 ++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/hu/humanshell/package.nix

diff --git a/pkgs/by-name/hu/humanshell/package.nix b/pkgs/by-name/hu/humanshell/package.nix
new file mode 100644
index 000000000000..a36106cba4f9
--- /dev/null
+++ b/pkgs/by-name/hu/humanshell/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "humanshell";
+  version = "1.0.3";
+
+  src = fetchFromGitHub {
+    owner = "juanparati";
+    repo = "humanshell";
+    tag = finalAttrs.version;
+    hash = "sha256-RoH9tXgefL4woXmKrXCX19O4iVWQvgi23r4UsG6ysFc=";
+  };
+
+  cargoHash = "sha256-u2++3IgDg8xZHPDgfSODLwHvVRXsfiNKeL+E0fXpOI0=";
+
+  meta = {
+    description = "Translate human expressions into shell expressions";
+    homepage = "https://github.com/juanparati/humanshell";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ juanparati ];
+    platforms = lib.platforms.unix;
+    longDescription = ''
+      A command-line tool that translates human expressions into shell commands
+      using the Anthropic API and Open AI API.
+    '';
+    mainProgram = "hs";
+  };
+})
