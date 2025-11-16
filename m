From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] logstash-filter-verifier: init at 1.6.3
Date: Sun, 16 Nov 2025 15:52:17 +0000
Message-ID: <462281.patch.6fb6ff1b306a@nixpkgs.nixlore.dev>
In-Reply-To: <462281@nixpkgs.nixlore.dev>
References: <462281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462281/commits/6fb6ff1b306a1b09726416525cb19c030731692d
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lo/logstash-filter-verifier/package.nix   | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/lo/logstash-filter-verifier/package.nix

diff --git a/pkgs/by-name/lo/logstash-filter-verifier/package.nix b/pkgs/by-name/lo/logstash-filter-verifier/package.nix
new file mode 100644
index 000000000000..7badde8d44ff
--- /dev/null
+++ b/pkgs/by-name/lo/logstash-filter-verifier/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "logstash-filter-verifier";
+  version = "1.6.3";
+
+  src = fetchFromGitHub {
+    owner = "magnusbaeck";
+    repo = "logstash-filter-verifier";
+    tag = finalAttrs.version;
+    hash = "sha256-JpZ1b2+NaL3AwHyBFJHzf3EZCXKYBpr3kVTo81g2Fmc=";
+  };
+
+  vendorHash = "sha256-GtEdURIV5ui6YtR1Pkx4zT5djJlcvK7tQktFQ4Fn1pI=";
+
+  postPatch = ''
+    substituteInPlace logstash-filter-verifier.go \
+      --replace-fail 'GitSummary = "(unknown)"' 'GitSummary = "${finalAttrs.version}"'
+  '';
+
+  ldflags = [ "-s -w" ];
+
+  nativeCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Run test cases against your Logstash pipelines";
+    homepage = "https://github.com/magnusbaeck/logstash-filter-verifier";
+    changelog = "https://github.com/magnusbaeck/logstash-filter-verifier/blob/${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.kpbaks ];
+    mainProgram = "logstash-filter-verifier";
+    platforms = lib.platforms.unix;
+  };
+})
