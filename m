From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tclPackages.tcl-cmark: init at 1.1
Date: Wed, 07 Oct 2026 06:52:55 +0000
Message-ID: <571198.patch.a4ba96e95d8f@nixpkgs.nixlore.dev>
In-Reply-To: <571198@nixpkgs.nixlore.dev>
References: <571198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571198/commits/a4ba96e95d8fdcd31a617bedb5795afd260164d4
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/tc/tcl-cmark/package.nix          | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/development/tcl-modules/by-name/tc/tcl-cmark/package.nix

diff --git a/pkgs/development/tcl-modules/by-name/tc/tcl-cmark/package.nix b/pkgs/development/tcl-modules/by-name/tc/tcl-cmark/package.nix
new file mode 100644
index 000000000000..e616a89160c3
--- /dev/null
+++ b/pkgs/development/tcl-modules/by-name/tc/tcl-cmark/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  mkTclDerivation,
+  fetchFromGitHub,
+  cmark-gfm,
+  pkg-config,
+}:
+
+mkTclDerivation (finalAttrs: {
+  pname = "tcl-cmark";
+  version = "1.1";
+
+  src = fetchFromGitHub {
+    owner = "apnadkarni";
+    repo = "tcl-cmark";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jvtvmbpttQlfLQfhhTpHn6q492DU51k0QJr/8omXhuY=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    cmark-gfm
+  ];
+
+  tclRequiresCheck = [
+    "cmark"
+  ];
+
+  doInstallCheck = true;
+  installCheckTarget = "test";
+
+  meta = {
+    description = "Tcl bindings to the cmark-gfm Github Flavoured CommonMark/Markdown library";
+    homepage = "https://github.com/apnadkarni/tcl-cmark";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ fgaz ];
+  };
+})
