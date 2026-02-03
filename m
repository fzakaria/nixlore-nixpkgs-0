From: "Malik" <abdelmalik.najhi@stud.hs-kempten.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] forgejo-mcp: init at 2.9.0
Date: Tue, 03 Feb 2026 15:41:30 +0000
Message-ID: <486589.patch.1fb1195f2e87@nixpkgs.nixlore.dev>
In-Reply-To: <486589@nixpkgs.nixlore.dev>
References: <486589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486589/commits/1fb1195f2e874daa6235d73ec0791498959cc2c9
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/forgejo-mcp/package.nix | 38 +++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/fo/forgejo-mcp/package.nix

diff --git a/pkgs/by-name/fo/forgejo-mcp/package.nix b/pkgs/by-name/fo/forgejo-mcp/package.nix
new file mode 100644
index 000000000000..78fa7334837c
--- /dev/null
+++ b/pkgs/by-name/fo/forgejo-mcp/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromCodeberg,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "forgejo-mcp";
+  version = "2.9.0";
+
+  src = fetchFromCodeberg {
+    owner = "goern";
+    repo = "forgejo-mcp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9H4UQIKRsmKifE9CGvtlkmwMfdsmczUmPckNVJwJqco=";
+  };
+
+  vendorHash = "sha256-AfQGVq6xeNC+01FdPGqDWvIVXMEp7B6SjAnbswuDdu0=";
+
+  ldflags = [
+    "-s"
+    "-X main.Version=${finalAttrs.version}"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Model Context Protocol (MCP) server for interacting with the Forgejo REST API";
+    longDescription = "This Model Context Protocol (MCP) server provides tools and resources for interacting with the Forgejo (specifically Codeberg.org) REST API";
+    homepage = "https://codeberg.org/goern/forgejo-mcp";
+    changelog = "https://codeberg.org/goern/forgejo-mcp/src/tag/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ malik ];
+    mainProgram = "forgejo-mcp";
+  };
+})
