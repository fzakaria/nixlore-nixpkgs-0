From: "Vincent Demeester" <vincent@sbr.pm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitmal: init at 1.0.2
Date: Mon, 05 Jan 2026 14:09:57 +0000
Message-ID: <477163.patch.d43db730215a@nixpkgs.nixlore.dev>
In-Reply-To: <477163@nixpkgs.nixlore.dev>
References: <477163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477163/commits/d43db730215a55936d045f1d1a4791a54a93b632
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Vincent Demeester <vincent@sbr.pm>
---
 pkgs/by-name/gi/gitmal/package.nix | 43 ++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/gi/gitmal/package.nix

diff --git a/pkgs/by-name/gi/gitmal/package.nix b/pkgs/by-name/gi/gitmal/package.nix
new file mode 100644
index 000000000000..7b1da50be876
--- /dev/null
+++ b/pkgs/by-name/gi/gitmal/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "gitmal";
+  version = "1.0.2";
+
+  src = fetchFromGitHub {
+    owner = "antonmedv";
+    repo = "gitmal";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-RDXtB/fgyqL3b5e2BVK5si5pIcw/un3KJy1/cU0GMXo=";
+  };
+
+  vendorHash = "sha256-12kkN1rh9OWG8YIr9KyHtm1TFJQPUtSpD6ub8zokAhQ=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Static site generator for Git repositories";
+    longDescription = ''
+      Gitmal generates static HTML pages for Git repositories with features including:
+      - File browsing with syntax highlighting
+      - Commit history visualization
+      - Markdown rendering
+      - Customizable themes
+    '';
+    homepage = "https://github.com/antonmedv/gitmal";
+    changelog = "https://github.com/antonmedv/gitmal/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ vdemeester ];
+    mainProgram = "gitmal";
+  };
+})
