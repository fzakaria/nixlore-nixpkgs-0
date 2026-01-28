From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustcast: init at 0.5.6
Date: Wed, 28 Jan 2026 21:00:55 +0000
Message-ID: <484859.patch.9070363bfc88@nixpkgs.nixlore.dev>
In-Reply-To: <484859@nixpkgs.nixlore.dev>
References: <484859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484859/commits/9070363bfc882c60f4af9a608bd4711618e15e90
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Hythera <87016780+Hythera@users.noreply.github.com>
---
 pkgs/by-name/ru/rustcast/package.nix | 35 ++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/ru/rustcast/package.nix

diff --git a/pkgs/by-name/ru/rustcast/package.nix b/pkgs/by-name/ru/rustcast/package.nix
new file mode 100644
index 000000000000..e8da09e7e8db
--- /dev/null
+++ b/pkgs/by-name/ru/rustcast/package.nix
@@ -0,0 +1,35 @@
+{
+  nix-update-script,
+  fetchFromGitHub,
+  rustPlatform,
+  apple-sdk,
+  lib,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rustcast";
+  version = "0.5.6";
+
+  src = fetchFromGitHub {
+    owner = "unsecretised";
+    repo = "rustcast";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-88vg+xdASskbYwLbEPGmHf8P1PL4PihJDXT1ua/cfCQ=";
+  };
+
+  nativeBuildInputs = [
+    apple-sdk
+  ];
+
+  cargoHash = "sha256-IvpvbsnWWI1I/1PmVfP6qXf8DzRknRBJjMixUp01xo8=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/unsecretised/rustcast/releases/tag/v${finalAttrs.version}";
+    description = "Modern Spotlight Alternative made opensource";
+    homepage = "https://github.com/unsecretised/rustcast";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.darwin;
+    maintainers = with lib.maintainers; [ eveeifyeve ];
+  };
+})
