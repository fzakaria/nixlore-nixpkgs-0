From: "Mohamed Hisham Abdelzaher" <mohamed.hisham.abdelzaher@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh-aw: init at 0.68.3
Date: Fri, 13 Feb 2026 22:34:23 +0000
Message-ID: <490246.patch.2201c7b7c92f@nixpkgs.nixlore.dev>
In-Reply-To: <490246@nixpkgs.nixlore.dev>
References: <490246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490246/commits/2201c7b7c92fd2cbb33b5089b46145285b277136
X-GitHub-Login: MH0386
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/gh-aw/package.nix | 48 +++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/gh/gh-aw/package.nix

diff --git a/pkgs/by-name/gh/gh-aw/package.nix b/pkgs/by-name/gh/gh-aw/package.nix
new file mode 100644
index 000000000000..b044cdccf2f2
--- /dev/null
+++ b/pkgs/by-name/gh/gh-aw/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  versionCheckHook,
+}:
+buildGoModule (finalAttrs: {
+  pname = "gh-aw";
+  version = "0.68.3";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "github";
+    repo = "gh-aw";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-P3psfcuzLJ0W+3iJbPI7lfWiy8CIfZsYyY/4bcLEEjs=";
+  };
+
+  vendorHash = "sha256-1BMh4mC62usE4pUCU5osHm1a1pBrXsp4YCumvvcAHIY=";
+
+  subPackages = [ "cmd/gh-aw" ];
+
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X"
+    "main.version=${finalAttrs.version}"
+  ];
+
+  meta = {
+    homepage = "https://github.com/github/gh-aw";
+    description = "gh extension for GitHub Agentic Workflows";
+    longDescription = ''
+      Repository automation, running the coding agents you know and
+      love, with strong guardrails in GitHub Actions.
+    '';
+    changelog = "https://github.com/github/gh-aw/releases/tag/v${finalAttrs.version}";
+    downloadPage = "https://github.com/github/gh-aw/releases";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ MH0386 ];
+    mainProgram = "gh-aw";
+  };
+})
