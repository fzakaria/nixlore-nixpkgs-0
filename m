From: "Akihiro Saiki" <sk@myuu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tcardgen: init at v0.9.0
Date: Fri, 09 Jan 2026 11:32:16 +0000
Message-ID: <478376.patch.80defae27921@nixpkgs.nixlore.dev>
In-Reply-To: <478376@nixpkgs.nixlore.dev>
References: <478376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478376/commits/80defae279215183bc67079e13d66aaca09ffcb8
X-GitHub-Login: Nanamiiiii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...d-error-string-in-test-for-hugo-pack.patch | 25 ++++++++++++
 pkgs/by-name/tc/tcardgen/package.nix          | 40 +++++++++++++++++++
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/tc/tcardgen/0001-test-fix-expected-error-string-in-test-for-hugo-pack.patch
 create mode 100644 pkgs/by-name/tc/tcardgen/package.nix

diff --git a/pkgs/by-name/tc/tcardgen/0001-test-fix-expected-error-string-in-test-for-hugo-pack.patch b/pkgs/by-name/tc/tcardgen/0001-test-fix-expected-error-string-in-test-for-hugo-pack.patch
new file mode 100644
index 000000000000..06f4a063257e
--- /dev/null
+++ b/pkgs/by-name/tc/tcardgen/0001-test-fix-expected-error-string-in-test-for-hugo-pack.patch
@@ -0,0 +1,25 @@
+From 962df00b9323b73c70ca1bfaa42c99700e56b0a0 Mon Sep 17 00:00:00 2001
+From: Akihiro Saiki <sk@myuu.dev>
+Date: Sat, 3 Jan 2026 11:52:02 +0900
+Subject: [PATCH] test: fix expected error string in test for `hugo` package
+
+---
+ pkg/hugo/frontmatter_test.go | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/pkg/hugo/frontmatter_test.go b/pkg/hugo/frontmatter_test.go
+index a8f103d..0124c0b 100644
+--- a/pkg/hugo/frontmatter_test.go
++++ b/pkg/hugo/frontmatter_test.go
+@@ -63,7 +63,7 @@ content`,
+ 			input: `---
+ title = "invalid format'
+ ---`,
+-			expectErr: errors.New("failed to unmarshal YAML: yaml: unmarshal errors:\n  line 1: cannot unmarshal !!str `title =...` into map[string]interface {}"),
++			expectErr: errors.New("\"_stream.yaml:1:1\": failed to unmarshal YAML: yaml: unmarshal errors:\n  line 1: cannot unmarshal !!str `title =...` into map[string]interface {}"),
+ 		},
+ 		{
+ 			desc: "Title is missing",
+-- 
+2.52.0
+
diff --git a/pkgs/by-name/tc/tcardgen/package.nix b/pkgs/by-name/tc/tcardgen/package.nix
new file mode 100644
index 000000000000..d0324b8324ec
--- /dev/null
+++ b/pkgs/by-name/tc/tcardgen/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  versionCheckHook,
+}:
+
+buildGoModule rec {
+  pname = "tcardgen";
+  version = "0.9.0";
+
+  src = fetchFromGitHub {
+    owner = "Ladicle";
+    repo = "tcardgen";
+    tag = "v${version}";
+    sha256 = "sha256-TojNst+KUbCEHf0Vbg3TyRy4F6jHidjmPL56gzL0Y1U=";
+  };
+
+  patches = [
+    ./0001-test-fix-expected-error-string-in-test-for-hugo-pack.patch
+  ];
+
+  vendorHash = "sha256-X39L1jDlgdwMALzsVIUBocqxvamrb+M5FZkDCkI5XCc=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  doInstallCheck = true;
+
+  meta = {
+    description = "TwitterCard(OGP) image generator for Hugo posts.";
+    homepage = "https://github.com/Ladicle/tcardgen";
+    license = lib.licenses.mit;
+    mainProgram = "tcardgen";
+    maintainers = with lib.maintainers; [ nanamiiiii ];
+    platforms = lib.platforms.all;
+  };
+}
