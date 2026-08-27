From: "idkdontaskm3" <idkdontaskm3@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taskim: init at 0.3.0
Date: Thu, 27 Aug 2026 21:32:24 +0000
Message-ID: <557174.patch.f89833ebf222@nixpkgs.nixlore.dev>
In-Reply-To: <557174@nixpkgs.nixlore.dev>
References: <557174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557174/commits/f89833ebf222d78edd9f3b9226152292a6ae2aee
X-GitHub-Login: idkdontaskm3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taskim/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/ta/taskim/package.nix

diff --git a/pkgs/by-name/ta/taskim/package.nix b/pkgs/by-name/ta/taskim/package.nix
new file mode 100644
index 000000000000..4941ed28c800
--- /dev/null
+++ b/pkgs/by-name/ta/taskim/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "taskim";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "RohanAdwankar";
+    repo = "taskim";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-I/BHVAEa1uhOUdps7ZezGuuyrj0vszOm2U95BTVFVss=";
+  };
+
+  __structuredAttrs = true;
+
+  cargoHash = "sha256-38e+xrZNRwqDvOsgBkFL3mtff2UuPGtsp9vJLKfuy6s=";
+
+  meta = {
+    description = "TUI Task Manager with vim-ish motions";
+    homepage = "https://github.com/RohanAdwankar/taskim";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ idkdontaskm3 ];
+    mainProgram = "taskim";
+  };
+})
