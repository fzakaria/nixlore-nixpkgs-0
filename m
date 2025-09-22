From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gitlab-ci-linter: init at 2.4.0
Date: Mon, 22 Sep 2025 13:57:47 +0000
Message-ID: <445230.patch.664b29a0eea1@nixpkgs.nixlore.dev>
In-Reply-To: <445230@nixpkgs.nixlore.dev>
References: <445230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445230/commits/664b29a0eea10730ca06a13fa946ba9a5f1f9f64
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitlab-ci-linter/package.nix | 35 ++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/gi/gitlab-ci-linter/package.nix

diff --git a/pkgs/by-name/gi/gitlab-ci-linter/package.nix b/pkgs/by-name/gi/gitlab-ci-linter/package.nix
new file mode 100644
index 000000000000..75232b7df528
--- /dev/null
+++ b/pkgs/by-name/gi/gitlab-ci-linter/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitLab,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "gitlab-ci-linter";
+  version = "2.4.0";
+
+  src = fetchFromGitLab {
+    owner = "orobardet";
+    repo = "gitlab-ci-linter";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zH7eeAJzazDf4LnfBxFKMIPIB4Gx4rn7DCEqBV5zIWo=";
+  };
+
+  vendorHash = "sha256-GKv7uWnY9UqDuzj/VcXTAjGJUyUEsZws3ORnPCX8mwU=";
+
+  # Build flags based on the project's Makefile
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+  env.CGO_ENABLED = 0;
+
+  meta = {
+    description = ".gitlab-ci.yml lint helper tool";
+    homepage = "https://gitlab.com/orobardet/gitlab-ci-linter";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ caniko ];
+    mainProgram = "gitlab-ci-linter";
+  };
+})
