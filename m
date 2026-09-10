From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker-dash: init at 0.1.3
Date: Thu, 10 Sep 2026 04:47:23 +0000
Message-ID: <561810.patch.a9476d24e5d6@nixpkgs.nixlore.dev>
In-Reply-To: <561810@nixpkgs.nixlore.dev>
References: <561810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561810/commits/a9476d24e5d643d9ce7d28ae8e0e8b3b7895a00c
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docker-dash/package.nix | 37 +++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/do/docker-dash/package.nix

diff --git a/pkgs/by-name/do/docker-dash/package.nix b/pkgs/by-name/do/docker-dash/package.nix
new file mode 100644
index 000000000000..934c02b8f076
--- /dev/null
+++ b/pkgs/by-name/do/docker-dash/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule (finalAttrs: {
+  pname = "docker-dash";
+  version = "0.1.3";
+
+  src = fetchFromGitHub {
+    owner = "GustavoCaso";
+    repo = "docker-dash";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MM4cuF99j0l8c2bwnXwnzKFykYijTbitN17Wz72H2yw=";
+  };
+
+  vendorHash = "sha256-yY/oKPvxUMHmowfqRHDlDNO4cDqCQndE/MRlH0UbVo8=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.Version=${finalAttrs.version}"
+  ];
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Keyboard-first Docker dashboard for the terminal";
+    mainProgram = "docker-dash";
+    homepage = "https://github.com/GustavoCaso/docker-dash";
+    changelog = "https://github.com/GustavoCaso/docker-dash/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      kangazero
+    ];
+  };
+})
