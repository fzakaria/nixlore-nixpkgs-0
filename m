From: "Matanya" <matanya@loewenthal.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kustomize-lint: init at 1.0.0
Date: Mon, 29 Dec 2025 16:57:29 +0000
Message-ID: <475092.patch.cd55958f8307@nixpkgs.nixlore.dev>
In-Reply-To: <475092@nixpkgs.nixlore.dev>
References: <475092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475092/commits/cd55958f830734cd768ecde4d702808e698edcee
X-GitHub-Login: matanyall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kustomize-lint/package.nix | 42 ++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ku/kustomize-lint/package.nix

diff --git a/pkgs/by-name/ku/kustomize-lint/package.nix b/pkgs/by-name/ku/kustomize-lint/package.nix
new file mode 100644
index 000000000000..f08ad2aae437
--- /dev/null
+++ b/pkgs/by-name/ku/kustomize-lint/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  kustomize-lint,
+  testers,
+}:
+
+buildGoModule rec {
+  pname = "kustomize-lint";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "groq";
+    repo = "kustomize-lint";
+    tag = "v${version}";
+    hash = "sha256-zVtF66A7w0RtEzZ9MNA4dqgxQUtpiUqcmnjslm4NxaE=";
+  };
+
+  vendorHash = "sha256-hCj3fmtt2lyD9ieGVPI1UXY1eDwBXEywOumzGJ+trXE=";
+
+  subPackages = [ "cmd/kustomize-lint" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  passthru.tests.version = testers.testVersion {
+    package = kustomize-lint;
+    command = "kustomize-lint --version";
+  };
+
+  meta = {
+    description = "Linter for Kustomize configuration files";
+    homepage = "https://github.com/groq/kustomize-lint";
+    changelog = "https://github.com/groq/kustomize-lint/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ matanyall ];
+    mainProgram = "kustomize-lint";
+  };
+}
