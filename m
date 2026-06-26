From: "ELHart05" <o.allaoua@esi-sba.dz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goldilocks: init at 4.15.1
Date: Fri, 26 Jun 2026 22:20:47 +0000
Message-ID: <535835.patch.0f960f52b335@nixpkgs.nixlore.dev>
In-Reply-To: <535835@nixpkgs.nixlore.dev>
References: <535835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535835/commits/0f960f52b335acb037574e6391530758d6e44ec9
X-GitHub-Login: ELHart05
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goldilocks/package.nix | 48 ++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/go/goldilocks/package.nix

diff --git a/pkgs/by-name/go/goldilocks/package.nix b/pkgs/by-name/go/goldilocks/package.nix
new file mode 100644
index 000000000000..bae70461f31c
--- /dev/null
+++ b/pkgs/by-name/go/goldilocks/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "goldilocks";
+  version = "4.15.1";
+
+  src = fetchFromGitHub {
+    owner = "FairwindsOps";
+    repo = "goldilocks";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ubfhj9pYSFpfWkYO1LkA+sW8wwh/dDgQnH91GhKMwKA=";
+  };
+
+  vendorHash = "sha256-dtVNxumYkzWihfI42R7LuXLGtELg5EnxH9FUMCL4u/4=";
+
+  __structuredAttrs = true;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+
+  meta = {
+    description = "Get your resource requests \"Just Right\"";
+    longDescription = ''
+      Goldilocks is a utility that can help you identify a starting point for
+      resource requests and limits. By using the Kubernetes
+      VerticalPodAutoscaler in recommendation mode, it gives you a dashboard
+      with suggested resource requests and limits for each workload, so you can
+      set them "just right".
+    '';
+    homepage = "https://goldilocks.docs.fairwinds.com/";
+    changelog = "https://github.com/FairwindsOps/goldilocks/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ELHart05 ];
+    mainProgram = "goldilocks";
+  };
+})
