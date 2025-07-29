From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tu: init at 0.4.0
Date: Tue, 29 Jul 2025 20:44:13 +0000
Message-ID: <429457.patch.e48861432974@nixpkgs.nixlore.dev>
In-Reply-To: <429457@nixpkgs.nixlore.dev>
References: <429457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429457/commits/e488614329741b5aeb6ea169a71e7f96c3492a36
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/by-name/tu/tu/package.nix | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/tu/tu/package.nix

diff --git a/pkgs/by-name/tu/tu/package.nix b/pkgs/by-name/tu/tu/package.nix
new file mode 100644
index 000000000000..8002aa4cd527
--- /dev/null
+++ b/pkgs/by-name/tu/tu/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "tu";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "ad-si";
+    repo = "tu";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ai3jzM5tAVc8goD188MPgtxPlrF3zOuvfNzGHSu5t4A=";
+  };
+
+  cargoHash = "sha256-tZilaezZfpIrN/aU/hN1i7lgeI98U/H9rgEny8PthY0=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI tool to convert a natural language date/time string to UTC";
+    homepage = "https://github.com/ad-si/tu";
+    changelog = "https://github.com/ad-si/tu/blob/${finalAttrs.src.tag}/changelog.md";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "tu";
+  };
+})
