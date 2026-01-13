From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ltfs: init at 2.4.8.3-10521
Date: Tue, 13 Jan 2026 16:17:41 +0000
Message-ID: <479735.patch.f8dd1c275605@nixpkgs.nixlore.dev>
In-Reply-To: <479735@nixpkgs.nixlore.dev>
References: <479735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479735/commits/f8dd1c275605efc303db83c5e5f40ab83f7983f7
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lt/ltfs/package.nix | 61 ++++++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/lt/ltfs/package.nix

diff --git a/pkgs/by-name/lt/ltfs/package.nix b/pkgs/by-name/lt/ltfs/package.nix
new file mode 100644
index 000000000000..8eedbdcb6747
--- /dev/null
+++ b/pkgs/by-name/lt/ltfs/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+  autoconf,
+  automake,
+  autoreconfHook,
+  fuse,
+  icu66,
+  libtool,
+  libxml2,
+  libuuid,
+  net-snmp,
+  pkg-config,
+  python3,
+}:
+stdenv.mkDerivation (finalattrs: {
+  pname = "ltfs";
+  version = "2.4.8.3-10521";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "LinearTapeFileSystem";
+    repo = "ltfs";
+    tag = "v${finalattrs.version}";
+    hash = "sha256-O1BwzUsGtFPqpSZJqmYOVQAdYW7FBr2G61ZBimbrXMo=";
+    fetchSubmodules = true;
+  };
+
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=declaration-after-statement";
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+    autoreconfHook
+    icu66
+    libtool
+    net-snmp
+    pkg-config
+  ];
+
+  buildInputs = [
+    fuse
+    libxml2
+    libuuid
+    (python3.withPackages (ps: with ps; [ xattr ]))
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Reference implementation of the LTFS format Spec for stand alone tape drive";
+    homepage = "https://github.com/LinearTapeFileSystem/ltfs";
+    changelog = "https://github.com/LinearTapeFileSystem/ltfs/releases/tag/v${finalattrs.version}";
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.amadejkastelic ];
+    platforms = lib.platforms.linux;
+  };
+})
