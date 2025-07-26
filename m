From: "shellhazard" <shellhazard@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-jsonschema: init at 0.20.0
Date: Sat, 26 Jul 2025 20:36:48 +0000
Message-ID: <428694.patch.04eefc0c3a85@nixpkgs.nixlore.dev>
In-Reply-To: <428694@nixpkgs.nixlore.dev>
References: <428694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428694/commits/04eefc0c3a855a1181815acea96af244e5a8aef8
X-GitHub-Login: shellhazard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-jsonschema/package.nix | 45 +++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/go/go-jsonschema/package.nix

diff --git a/pkgs/by-name/go/go-jsonschema/package.nix b/pkgs/by-name/go/go-jsonschema/package.nix
new file mode 100644
index 000000000000..791122bbe7a9
--- /dev/null
+++ b/pkgs/by-name/go/go-jsonschema/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+buildGoModule (finalAttrs: {
+  pname = "go-jsonschema";
+  version = "0.20.0";
+
+  src = fetchFromGitHub {
+    owner = "omissis";
+    repo = "go-jsonschema";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-e1eL5Blf9l4cSR7Tg740eTFza3ViJEiwLaoUsUZzQu4=";
+  };
+
+  vendorHash = "sha256-vHtigJ2YNFFWGxv6/pGwmmGE0Fn+2S7NguyrhVME7ak=";
+
+  ldflags = [
+    "-X main.version=v${finalAttrs.version}"
+    "-s"
+    "-w"
+  ];
+
+  env.GOWORK = "off";
+
+  # Tests are in a nested Go module which makes things difficult.
+  preBuild = ''
+    rm -rf tests
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A tool to generate Go data types from JSON Schema definitions.";
+    homepage = "https://github.com/omissis/go-jsonschema";
+    changelog = "https://github.com/omissis/go-jsonschema/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      shellhazard
+    ];
+    mainProgram = "go-jsonschema";
+  };
+})
