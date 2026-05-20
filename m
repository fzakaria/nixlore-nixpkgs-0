From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ralphex: init at 1.3.2
Date: Wed, 20 May 2026 14:46:31 +0000
Message-ID: <522260.patch.2d9ed0930114@nixpkgs.nixlore.dev>
In-Reply-To: <522260@nixpkgs.nixlore.dev>
References: <522260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522260/commits/2d9ed09301147ac8a5093a19cb27eff77b601cd2
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/ralphex/package.nix | 51 +++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/ra/ralphex/package.nix

diff --git a/pkgs/by-name/ra/ralphex/package.nix b/pkgs/by-name/ra/ralphex/package.nix
new file mode 100644
index 000000000000..02db0fb8a887
--- /dev/null
+++ b/pkgs/by-name/ra/ralphex/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  git,
+  installShellFiles,
+  writableTmpDirAsHomeHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "ralphex";
+  version = "1.3.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "umputun";
+    repo = "ralphex";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-4+U2m6dPH4u5RCt1eIeR1PMU90hDD13mmu+2bXnF7D0=";
+  };
+
+  vendorHash = null;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.revision=${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  nativeCheckInputs = [
+    git
+    writableTmpDirAsHomeHook
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  postInstall = ''
+    installShellCompletion completions/*
+  '';
+
+  meta = {
+    description = "Extended Ralph loop for autonomous AI-driven plan execution";
+    homepage = "https://ralphex.com/";
+    license = lib.licenses.mit;
+    mainProgram = "ralphex";
+    maintainers = [ lib.maintainers.sikmir ];
+  };
+})
