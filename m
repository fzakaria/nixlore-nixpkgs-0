From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ntfsprogs-plus: init at 1.0.0
Date: Sat, 06 Dec 2025 22:22:18 +0000
Message-ID: <468548.patch.4c6b7bd1ed70@nixpkgs.nixlore.dev>
In-Reply-To: <468548@nixpkgs.nixlore.dev>
References: <468548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468548/commits/4c6b7bd1ed70d70cce9617afef20aa3e151a0620
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nt/ntfsprogs-plus/package.nix | 54 ++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/nt/ntfsprogs-plus/package.nix

diff --git a/pkgs/by-name/nt/ntfsprogs-plus/package.nix b/pkgs/by-name/nt/ntfsprogs-plus/package.nix
new file mode 100644
index 000000000000..fe96e08882c4
--- /dev/null
+++ b/pkgs/by-name/nt/ntfsprogs-plus/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  libgcrypt,
+  gnutls,
+  gettext,
+  gitUpdater,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ntfsprogs-plus";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "ntfsprogs-plus";
+    repo = "ntfsprogs-plus";
+    tag = finalAttrs.version;
+    hash = "sha256-vbK/lnNMHTycw5H9ijLfX7uRB7mgsI6KGg8gfO3OCGk=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+    "man"
+    "doc"
+  ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    libgcrypt
+    gnutls
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isGnu) [ gettext ];
+
+  configureFlags = [ "--exec-prefix=\${prefix}" ];
+
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    description = "NTFS filesystem userspace utilities";
+    homepage = "https://github.com/ntfsprogs-plus/ntfsprogs-plus";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ ccicnce113424 ];
+    platforms = lib.platforms.unix;
+  };
+})
