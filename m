From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rita: rename to rita-legacy, update src attribute
Date: Thu, 18 Dec 2025 23:02:24 +0000
Message-ID: <472209.patch.92610c8086d9@nixpkgs.nixlore.dev>
In-Reply-To: <472209@nixpkgs.nixlore.dev>
References: <472209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472209/commits/92610c8086d908501222209b79bd1440c6be1f20
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rita-legacy/package.nix | 35 +++++++++++++++++++++++++
 pkgs/by-name/ri/rita/package.nix        | 35 -------------------------
 2 files changed, 35 insertions(+), 35 deletions(-)
 create mode 100644 pkgs/by-name/ri/rita-legacy/package.nix
 delete mode 100644 pkgs/by-name/ri/rita/package.nix

diff --git a/pkgs/by-name/ri/rita-legacy/package.nix b/pkgs/by-name/ri/rita-legacy/package.nix
new file mode 100644
index 000000000000..00d8d8e97398
--- /dev/null
+++ b/pkgs/by-name/ri/rita-legacy/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "rita-legacy";
+  version = "4.8.1";
+
+  src = fetchFromGitHub {
+    owner = "activecm";
+    repo = "rita-legacy";
+    tag = "v${version}";
+    hash = "sha256-By0JvQ4LTm+NEnRMadE1x2PiiYqnJQCsF3Fy+gHulXs=";
+  };
+
+  vendorHash = "sha256-KyC7VPgWlgKD6KWWRo3hFQHl2HjTub+VSMtJCpYE6Zk=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/activecm/rita/config.Version=${version}"
+    "-X=github.com/activecm/rita/config.ExactVersion=${version}"
+  ];
+
+  meta = {
+    description = "Framework for detecting command and control communication through network traffic analysis";
+    homepage = "https://github.com/activecm/rita-legacy";
+    changelog = "https://github.com/activecm/rita-legacy/releases/tag/v${version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "rita";
+  };
+}
diff --git a/pkgs/by-name/ri/rita/package.nix b/pkgs/by-name/ri/rita/package.nix
deleted file mode 100644
index c6ede0f19ee5..000000000000
--- a/pkgs/by-name/ri/rita/package.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule rec {
-  pname = "rita";
-  version = "4.8.1";
-
-  src = fetchFromGitHub {
-    owner = "activecm";
-    repo = "rita";
-    tag = "v${version}";
-    hash = "sha256-By0JvQ4LTm+NEnRMadE1x2PiiYqnJQCsF3Fy+gHulXs=";
-  };
-
-  vendorHash = "sha256-KyC7VPgWlgKD6KWWRo3hFQHl2HjTub+VSMtJCpYE6Zk=";
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X=github.com/activecm/rita/config.Version=${version}"
-    "-X=github.com/activecm/rita/config.ExactVersion=${version}"
-  ];
-
-  meta = {
-    description = "Framework for detecting command and control communication through network traffic analysis";
-    homepage = "https://github.com/activecm/rita";
-    changelog = "https://github.com/activecm/rita/releases/tag/v${version}";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ fab ];
-    mainProgram = "rita";
-  };
-}
