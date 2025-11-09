From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] resterm: init at 0.7.0
Date: Sun, 09 Nov 2025 15:15:08 +0000
Message-ID: <460074.patch.3908ef397430@nixpkgs.nixlore.dev>
In-Reply-To: <460074@nixpkgs.nixlore.dev>
References: <460074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460074/commits/3908ef397430617ec44865e0c337e1bfcfd98891
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/resterm/package.nix | 46 +++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/re/resterm/package.nix

diff --git a/pkgs/by-name/re/resterm/package.nix b/pkgs/by-name/re/resterm/package.nix
new file mode 100644
index 000000000000..6349b0231a01
--- /dev/null
+++ b/pkgs/by-name/re/resterm/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "resterm";
+  version = "0.7.0";
+
+  src = fetchFromGitHub {
+    owner = "unkn0wn-root";
+    repo = "resterm";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-yGFHCJUK9Cu3ZjSM59qY1y5iLJcbsB7WdZJ0XjJpO3g=";
+  };
+
+  vendorHash = "sha256-xM2X+ygaTQedeiy1qrRq5BYO0Jn9C44VR21gW/wvw1U=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+    "-X main.commit=${finalAttrs.src.rev}"
+    "-X main.date=1970-01-01T00:00:00Z"
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "-version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal client for HTTP/GraphQL/gRPC with support for WebSockets, SSE, workflows, profiling, OpenAPI and response diffs";
+    homepage = "https://github.com/unkn0wn-root/resterm";
+    changelog = "https://github.com/unkn0wn-root/resterm/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "resterm";
+  };
+})
