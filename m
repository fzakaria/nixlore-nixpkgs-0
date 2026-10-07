From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] sigtool2: init at 0.2.1
Date: Wed, 07 Oct 2026 03:52:26 +0000
Message-ID: <571168.patch.0465d686808e@nixpkgs.nixlore.dev>
In-Reply-To: <571168@nixpkgs.nixlore.dev>
References: <571168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571168/commits/0465d686808e59368dce7efe31fa1bad6a770588
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/by-name/si/sigtool2/package.nix    | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/os-specific/darwin/by-name/si/sigtool2/package.nix

diff --git a/pkgs/os-specific/darwin/by-name/si/sigtool2/package.nix b/pkgs/os-specific/darwin/by-name/si/sigtool2/package.nix
new file mode 100644
index 000000000000..ca3318e8d3da
--- /dev/null
+++ b/pkgs/os-specific/darwin/by-name/si/sigtool2/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  libplist,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "sigtool";
+  version = "0.2.2";
+
+  src = fetchFromGitHub {
+    owner = "nix-community";
+    repo = "sigtool";
+    rev = "v${version}";
+    sha256 = "sha256-czprDpXy+wflnzqIeCIqxwPewYIYv8xlKzRp6eEhcqw=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ openssl libplist ];
+
+  installFlags = [ "PREFIX=$(out)" ];
+
+  meta = {
+    description = "Tool for working with embedded signatures in Mach-O files";
+    homepage = "https://github.com/thefloweringash/sigtool";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    mainProgram = "sigtool";
+  };
+}
