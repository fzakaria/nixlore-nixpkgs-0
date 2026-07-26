From: "ryuryu333" <135518701+ryuryu333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gh-infra: init at 0.13.0
Date: Sun, 26 Jul 2026 14:45:38 +0000
Message-ID: <545978.patch.18b6dc590753@nixpkgs.nixlore.dev>
In-Reply-To: <545978@nixpkgs.nixlore.dev>
References: <545978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545978/commits/18b6dc5907532886834a94056cd7ceadbf93428f
X-GitHub-Login: ryuryu333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/gh-infra/package.nix | 47 ++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/gh/gh-infra/package.nix

diff --git a/pkgs/by-name/gh/gh-infra/package.nix b/pkgs/by-name/gh/gh-infra/package.nix
new file mode 100644
index 000000000000..8917e28bb5c7
--- /dev/null
+++ b/pkgs/by-name/gh/gh-infra/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+}:
+buildGoModule (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "gh-infra";
+  version = "0.13.0";
+
+  src = fetchFromGitHub {
+    owner = "babarot";
+    repo = "gh-infra";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-aQPJFOMLnMkaJ+lfpUBY2C6eEsXzAwTW6pDlyTyF6mI=";
+
+    # main.revision is always included in --version output.
+    # Preserve the resolved tag commit before removing Git metadata.
+    leaveDotGit = true;
+    postFetch = ''
+      cd "$out"
+      git rev-parse --verify --short HEAD > ldflags_revision
+      find . -type d -name .git -print0 | xargs -0 rm -rf
+    '';
+  };
+
+  vendorHash = "sha256-w0Ix1xpJQ5H4NttZCjF1ZWE0/o2US5K76X2bxMrtBF4=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=v${finalAttrs.version}"
+  ];
+
+  preBuild = ''
+    ldflags+=" -X main.revision=$(cat ldflags_revision)"
+  '';
+
+  meta = {
+    homepage = "https://github.com/babarot/gh-infra";
+    description = "Declarative GitHub infrastructure management via YAML";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ryuryu333 ];
+    mainProgram = "gh-infra";
+  };
+})
