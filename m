From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tclPackages.tkdnd: init at 2.9.5
Date: Sat, 09 May 2026 00:12:56 +0000
Message-ID: <518225.patch.e710ac340df7@nixpkgs.nixlore.dev>
In-Reply-To: <518225@nixpkgs.nixlore.dev>
References: <518225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518225/commits/e710ac340df791423f692ee6507ede235091562c
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tcl-modules/by-name/tk/tkdnd/package.nix  | 60 +++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/development/tcl-modules/by-name/tk/tkdnd/package.nix

diff --git a/pkgs/development/tcl-modules/by-name/tk/tkdnd/package.nix b/pkgs/development/tcl-modules/by-name/tk/tkdnd/package.nix
new file mode 100644
index 000000000000..77cccf80ae7a
--- /dev/null
+++ b/pkgs/development/tcl-modules/by-name/tk/tkdnd/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  mkTclDerivation,
+  fetchFromGitHub,
+
+  cmake,
+  xvfb,
+
+  tk,
+  libx11,
+  libxcursor,
+}:
+mkTclDerivation (finalAttrs: {
+  pname = "tkdnd";
+  version = "2.9.5";
+
+  src = fetchFromGitHub {
+    owner = "petasis";
+    repo = "tkdnd";
+    tag = "tkdnd-release-test-v${finalAttrs.version}";
+    hash = "sha256-VF1f9HSEThyFy3u7d3Kvo7EIpoosz6KpLOiHkf89PQI=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    xvfb
+  ];
+
+  buildInputs = [
+    tk
+    libx11
+    libxcursor
+  ];
+
+  postInstall = ''
+    mkdir -p $out/lib
+    mv $out/tkdnd${finalAttrs.version} $out/lib
+  '';
+
+  # Requires X server for tclRequiresCheck
+  postFixup = ''
+    export DISPLAY=:$((2000 + $RANDOM % 1000))
+    Xvfb $DISPLAY -screen 5 1024x768x8 &
+    xvfb_pid=$!
+  '';
+
+  tclRequiresCheck = [ "tkdnd" ];
+
+  postDist = ''
+    kill $xvfb_pid
+  '';
+
+  meta = {
+    description = "Extension to the Tk toolkit that adds native drag and drop support";
+    homepage = "https://github.com/petasis/tkdnd";
+    changelog = "https://github.com/petasis/tkdnd/raw/refs/tags/${finalAttrs.src.tag}/Changelog";
+    license = lib.licenses.tcltk;
+    maintainers = [ lib.maintainers.ryand56 ];
+  };
+})
