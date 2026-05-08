From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tclPackages.tkdnd: init at 2.9.5
Date: Fri, 08 May 2026 09:59:47 +0000
Message-ID: <517999.patch.2c053a662388@nixpkgs.nixlore.dev>
In-Reply-To: <517999@nixpkgs.nixlore.dev>
References: <517999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517999/commits/2c053a662388c735870eaddc42dc88c66abffb03
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tcl-modules/by-name/tk/tkdnd/package.nix  | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/development/tcl-modules/by-name/tk/tkdnd/package.nix

diff --git a/pkgs/development/tcl-modules/by-name/tk/tkdnd/package.nix b/pkgs/development/tcl-modules/by-name/tk/tkdnd/package.nix
new file mode 100644
index 000000000000..3cebdb4445a8
--- /dev/null
+++ b/pkgs/development/tcl-modules/by-name/tk/tkdnd/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  mkTclDerivation,
+  fetchFromGitHub,
+
+  tk,
+
+  libx11,
+  libxcursor,
+}:
+mkTclDerivation rec {
+  pname = "tkdnd";
+  version = "2.9.5";
+
+  src = fetchFromGitHub {
+    owner = "petasis";
+    repo = "tkdnd";
+    tag = "tkdnd-release-test-v${version}";
+    hash = "sha256-VF1f9HSEThyFy3u7d3Kvo7EIpoosz6KpLOiHkf89PQI=";
+  };
+
+  configureFlags = [
+    "--with-tk=${tk}/lib"
+    "--with-tkinclude=${lib.getDev tk}/include"
+  ];
+
+  buildInputs = [
+    libx11
+    libxcursor
+  ];
+
+  meta = {
+    description = "Extension to the Tk toolkit that adds native drag and drop support";
+    homepage = "https://github.com/petasis/tkdnd";
+    changelog = "https://github.com/petasis/tkdnd/raw/refs/tags/${src.tag}/Changelog";
+    license = lib.licenses.tcltk;
+    maintainers = [ lib.maintainers.ryand56 ];
+  };
+}
