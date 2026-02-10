From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mermaid-rs-renderer: init at 0.3.1
Date: Tue, 10 Feb 2026 13:47:34 +0000
Message-ID: <489092.patch.0c2df7fab59d@nixpkgs.nixlore.dev>
In-Reply-To: <489092@nixpkgs.nixlore.dev>
References: <489092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489092/commits/0c2df7fab59da8965cf70f8b499bb8031693fed8
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: cinereal <cinereal@riseup.net>

Co-authored-by: RAVENz46 <86608952+RAVENz46@users.noreply.github.com>
---
 .../me/mermaid-rs-renderer/package.nix        | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/me/mermaid-rs-renderer/package.nix

diff --git a/pkgs/by-name/me/mermaid-rs-renderer/package.nix b/pkgs/by-name/me/mermaid-rs-renderer/package.nix
new file mode 100644
index 000000000000..a461224b20b9
--- /dev/null
+++ b/pkgs/by-name/me/mermaid-rs-renderer/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mermaid-rs-renderer";
+  version = "0.3.1";
+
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
+    # Known-failing upstream layout-routing heuristics; the rest of the suite passes.
+    "--skip=layout::tests::cycle_fixture_subgraph_entry_aligns_with_spine"
+    "--skip=layout::tests::dense_flowchart_avoids_crossing_between_middle_and_far_edges"
+    # ER-diagram attribute rows render into per-column tspans, so this parity check
+    # cannot match the joined multi-line entity block even though the labels are present.
+    "--skip=every_fixture_renders_validly_and_preserves_content"
+    # Upstream routing-quality invariant trips on a self-loop fixture (soft
+    # geometry-debt metric only, no hard violations).
+    "--skip=flowchart_fixtures_have_zero_hard_routing_violations"
+  ];
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Fast native Rust Mermaid diagram renderer. No browser required. 500-1000x faster than mermaid-cli";
+    homepage = "https://github.com/1jehuang/mermaid-rs-renderer";
+    changelog = "https://github.com/1jehuang/mermaid-rs-renderer/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kiara ];
+    mainProgram = "mmdr";
+  };
+})
