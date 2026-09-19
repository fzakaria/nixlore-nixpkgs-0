From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crack-hash: init at 1.1.0-unstable-2025-12-31
Date: Sat, 19 Sep 2026 14:47:47 +0000
Message-ID: <564950.patch.0b122b0b9d84@nixpkgs.nixlore.dev>
In-Reply-To: <564950@nixpkgs.nixlore.dev>
References: <564950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564950/commits/0b122b0b9d846a92a226ba511ccbbe27661ea58f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hash cracking tool

https://github.com/kOaDT/crack-hash
---
 pkgs/by-name/cr/crack-hash/package.nix | 38 ++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/cr/crack-hash/package.nix

diff --git a/pkgs/by-name/cr/crack-hash/package.nix b/pkgs/by-name/cr/crack-hash/package.nix
new file mode 100644
index 000000000000..d679acbe52e8
--- /dev/null
+++ b/pkgs/by-name/cr/crack-hash/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "crack-hash";
+  version = "1.1.0-unstable-2025-12-31";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "kOaDT";
+    repo = "crack-hash";
+    # https://github.com/kOaDT/crack-hash/issues/2
+    rev = "887bedec144b59488b93dbe33a6f781f83360ea7";
+    hash = "sha256-h2NEuyEX5JEpSmtT7Pn/TJkKeMx+dupLQo4iLHcw3AY=";
+  };
+
+  cargoHash = "sha256-mD/3pWY8jf8QCgtYYtPxyVD6SheYi76tNhoJ4uyJ0WU=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Hash cracking tool";
+    homepage = "https://github.com/kOaDT/crack-hash";
+    # https://github.com/kOaDT/crack-hash/issues/1
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "crack-hash";
+  };
+})
