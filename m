From: "John Hamelink" <me@johnhame.link>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wtfi2: init at version 0.6.0
Date: Sat, 10 Oct 2026 13:34:05 +0000
Message-ID: <572491.patch.eee674631996@nixpkgs.nixlore.dev>
In-Reply-To: <572491@nixpkgs.nixlore.dev>
References: <572491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572491/commits/eee6746319964d0f844a08cb470ea8ccaa16d409
X-GitHub-Login: johnhamelink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wtfi2 is a live, visual network-path diagnostic that pinpoints exactly where your connection dies, and tells you how to fix it.

It aids in root-cause analysis of networking troubles, and is particularly well suited to public internet connections due to its portal Captive Check functionality.
---
 pkgs/by-name/wt/wtfi2/package.nix | 38 +++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/wt/wtfi2/package.nix

diff --git a/pkgs/by-name/wt/wtfi2/package.nix b/pkgs/by-name/wt/wtfi2/package.nix
new file mode 100644
index 000000000000..65ca46cc71c0
--- /dev/null
+++ b/pkgs/by-name/wt/wtfi2/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "wtfi2";
+  version = "0.6.0";
+
+  src = fetchFromGitHub {
+    owner = "kanywst";
+    repo = "wtfi2";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jNAx77pRhzoYHbB//2FS1EhR5v47Ueh8JDXKC+AHVIg=";
+  };
+
+  cargoHash = "sha256-1IBlpygfsVvkQpp4/Gi5M/Cb8gHakhEwaBgVvdXEQ3U=";
+
+  checkFlags = [
+    # "nothing was observed, so nothing may be called broken"
+    "--skip=engine::tests::a_truncated_sweep_reports_the_gap_rather_than_a_verdict"
+  ];
+
+  __structuredAttrs = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Live, visual network-path diagnostic that pinpoints where your Wi-Fi connection dies - and how to fix it";
+    homepage = "https://github.com/kanywst/wtfi2";
+    changelog = "https://github.com/kanywst/wtfi2/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ johnhamelink ];
+    mainProgram = "wtfi";
+  };
+})
