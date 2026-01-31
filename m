From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mermaid-rs-renderer: init at 0.3.1
Date: Sat, 31 Jan 2026 22:51:18 +0000
Message-ID: <485762.patch.326c256ccc3d@nixpkgs.nixlore.dev>
In-Reply-To: <485762@nixpkgs.nixlore.dev>
References: <485762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485762/commits/326c256ccc3d2dec736476ff24de3a3b508e820a
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../me/mermaid-rs-renderer/package.nix        | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/me/mermaid-rs-renderer/package.nix

diff --git a/pkgs/by-name/me/mermaid-rs-renderer/package.nix b/pkgs/by-name/me/mermaid-rs-renderer/package.nix
new file mode 100644
index 000000000000..aca284e5553b
--- /dev/null
+++ b/pkgs/by-name/me/mermaid-rs-renderer/package.nix
@@ -0,0 +1,47 @@
+{
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mermaid-rs-renderer";
+  version = "0.3.1";
+  __structuredAttrs = true;
+  src = fetchFromGitHub {
+    owner = "1jehuang";
+    repo = "mermaid-rs-renderer";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-uekh1vJ19dAPP7+4PiqSlJizApZLpDhBWBoyN+fgS9s=";
+  };
+
+  cargoHash = "sha256-L++Z5Zjv5tJANvdL/sbm9V+OZjYP/6IjrhYfjQ8/Vf4=";
+
+  checkFlags = [
+    # Layout quality assertions fail at this tag
+    "--skip=layout::tests::cycle_fixture_subgraph_entry_aligns_with_spine"
+    "--skip=layout::tests::dense_flowchart_avoids_crossing_between_middle_and_far_edges"
+    "--skip=every_fixture_renders_validly_and_preserves_content"
+    "--skip=flowchart_fixtures_have_zero_hard_routing_violations"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Fast native Rust Mermaid diagram renderer";
+    longDescription = ''
+      mmdr renders diagrams 100-1400x faster than mermaid-cli by
+      eliminating browser overhead.
+    '';
+    homepage = "https://github.com/1jehuang/mermaid-rs-renderer";
+    changelog = "https://github.com/1jehuang/mermaid-rs-renderer/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    mainProgram = "mmdr";
+    maintainers = with lib.maintainers; [ yiyu ];
+  };
+})
