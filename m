From: "Roman Balashov" <ubermailbox@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.docker.docker: init at 0.17.0
Date: Wed, 01 Oct 2025 23:50:37 +0000
Message-ID: <447852.patch.278b84e1e5f9@nixpkgs.nixlore.dev>
In-Reply-To: <447852@nixpkgs.nixlore.dev>
References: <447852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447852/commits/278b84e1e5f9668673065f47c35c1be50b82a113
X-GitHub-Login: kozm9000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     |  2 +
 .../extensions/docker.docker/default.nix      | 48 +++++++++++++++++++
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/docker.docker/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index f4a4e1ae49f6..11d8eb630aad 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1366,6 +1366,8 @@ let
         };
       };
 
+      docker.docker = callPackage ./docker.docker { };
+
       donjayamanne.githistory = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "githistory";
diff --git a/pkgs/applications/editors/vscode/extensions/docker.docker/default.nix b/pkgs/applications/editors/vscode/extensions/docker.docker/default.nix
new file mode 100644
index 000000000000..744005cb66d3
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/docker.docker/default.nix
@@ -0,0 +1,48 @@
+{
+  stdenv,
+  lib,
+  vscode-utils,
+}:
+
+let
+  supported = {
+    x86_64-linux = {
+      hash = "sha256-2m1hVQ497zQs2pmk+F+5thO4cz7dP4dDEPznPBqKfX0=";
+      arch = "linux-x64";
+    };
+    x86_64-darwin = {
+      hash = "sha256-U2BcDUiper4chL8rF4ZUSos7erfXaq1LNqYYsRe2GDk=";
+      arch = "darwin-x64";
+    };
+    aarch64-linux = {
+      hash = "sha256-qYdYmPZPlf++cJWLbhvqeO0uePbAJE4hL2bVYlKbk0c=";
+      arch = "linux-arm64";
+    };
+    aarch64-darwin = {
+      hash = "sha256-oN3CWc/OLbeuyKfdPoh26yUQzH3d6YfpxacByWM43qk=";
+      arch = "darwin-arm64";
+    };
+  };
+
+  base =
+    supported.${stdenv.hostPlatform.system}
+      or (throw "unsupported platform ${stdenv.hostPlatform.system}");
+
+in
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = base // {
+    publisher = "docker";
+    name = "docker";
+    version = "0.17.0";
+  };
+
+  meta = {
+    description = "Official Docker DX (Developer Experience) extension. Edit smarter, ship faster with an enhanced Docker-development experience.";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=docker.docker";
+    homepage = "https://github.com/docker/vscode-extension#readme";
+    changelog = "https://marketplace.visualstudio.com/items/docker.docker/changelog";
+    license = lib.licenses.asl20;
+    platforms = builtins.attrNames supported;
+    maintainers = [ lib.maintainers.kozm9000 ];
+  };
+}
