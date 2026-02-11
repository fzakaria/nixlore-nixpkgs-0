From: "Maevi" <me@maevi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbmail: init at 3.5.5
Date: Wed, 11 Feb 2026 17:19:27 +0000
Message-ID: <489477.patch.3bb95d4b0f43@nixpkgs.nixlore.dev>
In-Reply-To: <489477@nixpkgs.nixlore.dev>
References: <489477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489477/commits/3bb95d4b0f43b63fbfc19d0a2ae253249b13edfe
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbmail/package.nix | 61 ++++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/db/dbmail/package.nix

diff --git a/pkgs/by-name/db/dbmail/package.nix b/pkgs/by-name/db/dbmail/package.nix
new file mode 100644
index 000000000000..76d1f84bbf15
--- /dev/null
+++ b/pkgs/by-name/db/dbmail/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+
+  pkg-config,
+  curlMinimal,
+  glib,
+  gmime3,
+  libevent,
+  libmhash,
+  libxcrypt,
+  libzdb,
+  openssl,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dbmail";
+  version = "3.5.5";
+
+  src = fetchFromGitHub {
+    owner = "dbmail";
+    repo = "dbmail";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-uoK+sj/CQ2CcliQ+vtE9Q3BWVbzpQ5MP8xHVIxe6w2o=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    curlMinimal
+    glib
+    gmime3
+    libmhash
+    libevent
+    libxcrypt
+    libzdb
+    openssl
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+  enableParallelBuilding = true;
+
+  configureFlags = [ "--with-zdb=${libzdb}" ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Highly available Message Delivery Agent using SQL storage";
+    homepage = "https://dbmail.org";
+    downloadPage = "https://github.com/dbmail/dbmail";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    mainProgram = "dbmail-imapd";
+    maintainers = with lib.maintainers; [ maevii ];
+  };
+})
