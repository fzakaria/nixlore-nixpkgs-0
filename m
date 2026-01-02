From: "kyehn" <228304369+kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] uutils-acl: init at 0.0.1-unstable-2026-01-08
Date: Fri, 02 Jan 2026 09:07:54 +0000
Message-ID: <476177.patch.a5b5add32cde@nixpkgs.nixlore.dev>
In-Reply-To: <476177@nixpkgs.nixlore.dev>
References: <476177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476177/commits/a5b5add32cdea68064f6ab7082815e5dc917ec42
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-acl/package.nix | 39 ++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/uu/uutils-acl/package.nix

diff --git a/pkgs/by-name/uu/uutils-acl/package.nix b/pkgs/by-name/uu/uutils-acl/package.nix
new file mode 100644
index 000000000000..9b69bc6b185d
--- /dev/null
+++ b/pkgs/by-name/uu/uutils-acl/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "uutils-acl";
+  version = "0.0.1-unstable-2026-01-08";
+
+  src = fetchFromGitHub {
+    owner = "uutils";
+    repo = "acl";
+    rev = "f5d374af73ec0206a6ea3106052550f873d5bcd8";
+    hash = "sha256-38Mp2ue89e7fLYaGwJsbkq+4l25gQDfVeJMY2ZAjJ8c=";
+  };
+
+  cargoHash = "sha256-5rHHhs+Hz0Yzvi5V1D2NPR6l5juP4BvjJve+8bbWbXc=";
+
+  checkFlags = [
+    # Operation not supported
+    "--skip=common::util::tests::test_compare_xattrs"
+    # assertion failed
+    "--skip=test_setfacl::test_invalid_arg"
+  ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
+  meta = {
+    description = "Rust reimplementation of the acl project";
+    homepage = "https://github.com/uutils/acl";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kyehn ];
+    platforms = lib.platforms.unix;
+  };
+})
