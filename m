From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] h2spec: init at 2.6.0
Date: Tue, 06 Jan 2026 20:19:43 +0000
Message-ID: <477541.patch.a7fb87cce51f@nixpkgs.nixlore.dev>
In-Reply-To: <477541@nixpkgs.nixlore.dev>
References: <477541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477541/commits/a7fb87cce51f745b1d2da5bcd652b4a83d740e85
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing tool for HTTP/2 implementation

https://github.com/summerwind/h2spec
---
 pkgs/by-name/h2/h2spec/package.nix | 40 ++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/h2/h2spec/package.nix

diff --git a/pkgs/by-name/h2/h2spec/package.nix b/pkgs/by-name/h2/h2spec/package.nix
new file mode 100644
index 000000000000..4171f1e2390c
--- /dev/null
+++ b/pkgs/by-name/h2/h2spec/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildGoModule rec {
+  pname = "h2spec";
+  version = "2.6.0";
+
+  src = fetchFromGitHub {
+    owner = "summerwind";
+    repo = "h2spec";
+    tag = "v${version}";
+    hash = "sha256-HEvaE363bqwE9o0FPue+x+SaThohmCWbFXSraB0hP1I=";
+  };
+
+  vendorHash = "sha256-LR5YN0M8PQjQMMsbhQvITFXuhNG8J/poijYeeh2fHYs=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.VERSION=${version}"
+    "-X main.COMMIT=${version}"
+  ];
+
+  doInstallCheck = true;
+
+  meta = {
+    description = "Testing tool for HTTP/2 implementation";
+    homepage = "https://github.com/summerwind/h2spec";
+    changelog = "https://github.com/summerwind/h2spec/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "h2spec";
+  };
+}
