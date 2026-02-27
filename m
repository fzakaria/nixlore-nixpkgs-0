From: "jaredmontoya" <49511278+jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nbted: init at 1.5.2-unstable-2026-02-27
Date: Fri, 27 Feb 2026 15:41:55 +0000
Message-ID: <494845.patch.b44428ffce59@nixpkgs.nixlore.dev>
In-Reply-To: <494845@nixpkgs.nixlore.dev>
References: <494845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494845/commits/b44428ffce59130710f10121798a454f47275b67
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nb/nbted/package.nix | 32 +++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/nb/nbted/package.nix

diff --git a/pkgs/by-name/nb/nbted/package.nix b/pkgs/by-name/nb/nbted/package.nix
new file mode 100644
index 000000000000..93caf4fa8d13
--- /dev/null
+++ b/pkgs/by-name/nb/nbted/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nbted";
+  version = "1.5.2-unstable-2026-02-27";
+
+  src = fetchFromGitHub {
+    owner = "C4K3";
+    repo = "nbted";
+    rev = "ce89021a2d84e80331ef7fdc84fa9c53fa80a671";
+    hash = "sha256-TCllGon6x4gWlZYIxzcH0GXs/+M57VepyyGz8RyG1o8=";
+  };
+
+  cargoHash = "sha256-IMF5vc9p/+M/gMrUxOE3eojdATfera5dD62kcJEpzd8=";
+
+  env.VERGEN_GIT_SHA = finalAttrs.src.rev;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Command-line NBT editor";
+    homepage = "https://github.com/C4K3/nbted";
+    license = lib.licenses.cc0;
+    maintainers = with lib.maintainers; [ jaredmontoya ];
+    mainProgram = "nbted";
+  };
+})
