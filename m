From: =?utf-8?q?Jakub_Koz=C5=82owski?= <kubukoz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fakecloud: init at 0.13.3
Date: Tue, 05 May 2026 21:42:54 +0000
Message-ID: <517036.patch.25f55a0e0b02@nixpkgs.nixlore.dev>
In-Reply-To: <517036@nixpkgs.nixlore.dev>
References: <517036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517036/commits/25f55a0e0b0295910d6a0a868c2a31a5fe5fdf71
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Free, open-source AWS emulator (LocalStack alternative) covering 33
services and 2,422 operations.

Uses prebuilt binary releases via the new buildGithubBinary helper.

https://github.com/faiscadev/fakecloud/releases/tag/v0.13.3
---
 pkgs/by-name/fa/fakecloud/package.nix  | 27 ++++++++++++++++++++++++++
 pkgs/by-name/fa/fakecloud/sources.json | 21 ++++++++++++++++++++
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/fa/fakecloud/package.nix
 create mode 100644 pkgs/by-name/fa/fakecloud/sources.json

diff --git a/pkgs/by-name/fa/fakecloud/package.nix b/pkgs/by-name/fa/fakecloud/package.nix
new file mode 100644
index 000000000000..287ae48eb741
--- /dev/null
+++ b/pkgs/by-name/fa/fakecloud/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildGithubBinary,
+  testers,
+  fakecloud,
+}:
+
+buildGithubBinary {
+  pname = "fakecloud";
+  owner = "faiscadev";
+  repo = "fakecloud";
+  sourcesJson = ./sources.json;
+
+  passthru.tests.version = testers.testVersion {
+    package = fakecloud;
+    command = "fakecloud --version";
+  };
+
+  meta = {
+    description = "Free, open-source AWS emulator (LocalStack alternative)";
+    homepage = "https://github.com/faiscadev/fakecloud";
+    downloadPage = "https://github.com/faiscadev/fakecloud/releases";
+    license = lib.licenses.agpl3Only;
+    mainProgram = "fakecloud";
+    maintainers = with lib.maintainers; [ kubukoz ];
+  };
+}
diff --git a/pkgs/by-name/fa/fakecloud/sources.json b/pkgs/by-name/fa/fakecloud/sources.json
new file mode 100644
index 000000000000..6377b348a536
--- /dev/null
+++ b/pkgs/by-name/fa/fakecloud/sources.json
@@ -0,0 +1,21 @@
+{
+  "version": "0.13.3",
+  "assets": {
+    "aarch64-darwin": {
+      "asset": "fakecloud-v0.13.3-darwin-arm64.tar.gz",
+      "sha256": "1gi439kzxm4jph9i7j6d20jjdn8wc1mgmcy2sj629gs86cmxzrb7"
+    },
+    "aarch64-linux": {
+      "asset": "fakecloud-v0.13.3-linux-arm64.tar.gz",
+      "sha256": "0cnvnr43c501shrd0drfqz1cj59c6j313xl9dmbzdw7j8zbam3dd"
+    },
+    "x86_64-darwin": {
+      "asset": "fakecloud-v0.13.3-darwin-amd64.tar.gz",
+      "sha256": "06l0s4dwl43m7h4avz5sv7x0w3abaxi3yr73nra4qh016f59nsnk"
+    },
+    "x86_64-linux": {
+      "asset": "fakecloud-v0.13.3-linux-amd64.tar.gz",
+      "sha256": "1y6nrgw86lr62cdzfnav8q01p36gpn826d7vkr82z7bp9lffb60c"
+    }
+  }
+}
