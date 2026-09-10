From: "Franta Bartik" <fb@franta.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tea-dash: init at 0.3.7
Date: Thu, 10 Sep 2026 16:28:34 +0000
Message-ID: <561949.patch.d678690ace65@nixpkgs.nixlore.dev>
In-Reply-To: <561949@nixpkgs.nixlore.dev>
References: <561949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561949/commits/d678690ace6560728e485b32077fb67fb9afe1ee
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/gbarany/tea-dash

Assisted-by: nix-init
(cherry picked from commit 8cef61c44ebced63c6be4311b866d929e9fd29f7)
---
 pkgs/by-name/te/tea-dash/package.nix | 49 ++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/te/tea-dash/package.nix

diff --git a/pkgs/by-name/te/tea-dash/package.nix b/pkgs/by-name/te/tea-dash/package.nix
new file mode 100644
index 000000000000..5c3304c3f003
--- /dev/null
+++ b/pkgs/by-name/te/tea-dash/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  gitMinimal,
+  nix-update-script,
+  testers,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "tea-dash";
+  version = "0.3.7";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "gbarany";
+    repo = "tea-dash";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SbbrPWL33PrD02S58c50Gk9xOiu/5pRuccK9vrKViqE=";
+  };
+
+  vendorHash = "sha256-pnZbFXZX34xUUUMCR8zSplbBnwdYfrPDRssHQDcBA6o=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/gbarany/tea-dash/internal/build.Version=${finalAttrs.version}"
+    "-X=github.com/gbarany/tea-dash/internal/build.Commit=${finalAttrs.src.rev}"
+    "-X=github.com/gbarany/tea-dash/internal/build.Date=1970-01-01T00:00:00Z"
+  ];
+
+  nativeCheckInputs = [ gitMinimal ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+    };
+  };
+
+  meta = {
+    description = "gh-dash-style terminal dashboard (TUI) for Gitea & Forgejo — PRs, issues, notifications, Actions runs, and branches";
+    homepage = "https://github.com/gbarany/tea-dash";
+    changelog = "https://github.com/gbarany/tea-dash/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ frantathefranta ];
+    mainProgram = "tea-dash";
+  };
+})
