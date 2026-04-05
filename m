From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnfinder: init at 1.1.6
Date: Sun, 05 Apr 2026 04:24:03 +0000
Message-ID: <506865.patch.ef96e14d1a42@nixpkgs.nixlore.dev>
In-Reply-To: <506865@nixpkgs.nixlore.dev>
References: <506865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506865/commits/ef96e14d1a420f0e6a7e4f2f403b891b50db924a
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Attila Oláh <attila@dorn.haus>
---
 pkgs/by-name/gn/gnfinder/package.nix | 35 ++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/gn/gnfinder/package.nix

diff --git a/pkgs/by-name/gn/gnfinder/package.nix b/pkgs/by-name/gn/gnfinder/package.nix
new file mode 100644
index 000000000000..d6d45acafe1e
--- /dev/null
+++ b/pkgs/by-name/gn/gnfinder/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule (finalAttrs: {
+  pname = "gnfinder";
+  version = "1.1.6";
+
+  src = fetchFromGitHub {
+    owner = "gnames";
+    repo = "gnfinder";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-huv9NnFQAZwzjZ7EYF0XNDXWBHA3F9yOjLRqxEvLzd0=";
+  };
+
+  vendorHash = "sha256-28+KOS5qeSvhkC5QgzwzOKyqqFlbtnUHTsBgZj8vBa0=";
+
+  subPackages = [ "." ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/gnames/gnfinder/ent/version.Version=${finalAttrs.version}"
+  ];
+
+  meta = {
+    description = "Find and verify scientific names in text";
+    homepage = "https://github.com/gnames/gnfinder";
+    changelog = "https://github.com/gnames/gnfinder/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "gnfinder";
+    maintainers = with lib.maintainers; [ attila ];
+  };
+})
