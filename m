From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] go-csp-collector: init at 0.0.16-unstable-2025-10-10
Date: Sat, 25 Oct 2025 18:54:03 +0000
Message-ID: <455610.patch.9a4f7a19e46a@nixpkgs.nixlore.dev>
In-Reply-To: <455610@nixpkgs.nixlore.dev>
References: <455610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455610/commits/9a4f7a19e46a99d2a35c28ba3b929e4d7d03f3e1
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-csp-collector/package.nix | 49 ++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/go/go-csp-collector/package.nix

diff --git a/pkgs/by-name/go/go-csp-collector/package.nix b/pkgs/by-name/go/go-csp-collector/package.nix
new file mode 100644
index 000000000000..73046b614b05
--- /dev/null
+++ b/pkgs/by-name/go/go-csp-collector/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "go-csp-collector";
+  version = "0.0.16-unstable-2025-10-10";
+
+  src = fetchFromGitHub {
+    owner = "jacobbednarz";
+    repo = "go-csp-collector";
+    rev = "a0cf22ac6d1f5c8972bf53671ba174767d2adcd5";
+    hash = "sha256-xFvO8ZuJQ5luCDOTPHtVeb1+3VvIKSwjt2TqkxBIY58=";
+  };
+
+  vendorHash = "sha256-SrQahSHO5ZIkcLR3BR5CR5BTStW1pH1Ij1Eql0b3tuU=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.Rev=${finalAttrs.version}"
+  ];
+
+  postInstall = ''
+    install -Dm644 init/go-csp-collector.service $out/lib/systemd/system/go-csp-collector.service
+
+    substituteInPlace $out/lib/systemd/system/go-csp-collector.service \
+      --replace-fail "/usr/local/bin/go-csp-collector" "$out/bin/go-csp-collector"
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A content security policy violation collector written in Golang";
+    homepage = "https://github.com/jacobbednarz/go-csp-collector";
+    changelog = "https://github.com/jacobbednarz/go-csp-collector/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    mainProgram = "go-csp-collector";
+    maintainers = with lib.maintainers; [ stepbrobd ];
+  };
+})
