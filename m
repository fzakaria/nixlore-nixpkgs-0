From: "Juan Lago" <juan@leadsupply.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] humanshell: init at 1.0.3
Date: Thu, 08 Jan 2026 11:19:40 +0000
Message-ID: <478044.patch.4ab2581341ca@nixpkgs.nixlore.dev>
In-Reply-To: <478044@nixpkgs.nixlore.dev>
References: <478044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478044/commits/4ab2581341ca486978a1ec0eba948cb7ad1a01aa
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
index 000000000000..5859033cf87a
--- /dev/null
+++ b/pkgs/by-name/hu/humanshell/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "humanshell";
+  version = "1.0.3";
+
+  src = fetchFromGitHub {
+    owner = "juanparati";
+    repo = "humanshell";
+    rev = version;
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
+}
