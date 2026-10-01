From: "Nandakumar Edamana" <nandakumar@nandakumar.co.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vara: init at 0.1.260926
Date: Thu, 01 Oct 2026 14:31:40 +0000
Message-ID: <569047.patch.9db43f8f99b0@nixpkgs.nixlore.dev>
In-Reply-To: <569047@nixpkgs.nixlore.dev>
References: <569047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569047/commits/9db43f8f99b067c5225eb144b3a10faff741aaa9
X-GitHub-Login: nandedamana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vara/package.nix | 46 ++++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/va/vara/package.nix

diff --git a/pkgs/by-name/va/vara/package.nix b/pkgs/by-name/va/vara/package.nix
new file mode 100644
index 000000000000..59e41a5dffd7
--- /dev/null
+++ b/pkgs/by-name/va/vara/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  desktop-file-utils,
+  fetchurl,
+  gtk3,
+  pkg-config,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vara";
+  version = "0.1.260926";
+
+  src = fetchurl {
+    url = "https://nandakumar.co.in/software/vara/downloads/0.1/vara-0.1.260926.tar.gz";
+    hash = "sha256-xcEzK7BjdgMIifMfyepYVfErorJrS6uZSm3Ux5cHJ5o=";
+  };
+
+  nativeBuildInputs = [
+    desktop-file-utils
+    pkg-config
+  ];
+
+  buildInputs = [
+    desktop-file-utils
+    gtk3
+  ];
+
+  __structuredAttrs = true;
+  strictDeps = true;
+  enableParallelBuilding = true;
+
+  # false alarm, as far as Vara 0.1.260926 is concerned
+  NIX_CFLAGS_COMPILE = "-Wno-error=format-security";
+
+  installFlags = [ "PREFIX=$(out)" ];
+
+  meta = {
+    description = "Minimalist digital painting";
+    mainProgram = "vara";
+    homepage = "https://nandakumar.co.in/software/vara/";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ nandedamana ];
+  };
+})
