From: "Turtley12" <76929530+Turtley12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ratpoison-sloppymove: init at 1.01
Date: Wed, 06 May 2026 02:46:15 +0000
Message-ID: <517112.patch.044bb90f7577@nixpkgs.nixlore.dev>
In-Reply-To: <517112@nixpkgs.nixlore.dev>
References: <517112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517112/commits/044bb90f757797d8f37190f51e6d01ab94de81fe
X-GitHub-Login: turtley12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ra/ratpoison-sloppymove/package.nix       | 58 +++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/ra/ratpoison-sloppymove/package.nix

diff --git a/pkgs/by-name/ra/ratpoison-sloppymove/package.nix b/pkgs/by-name/ra/ratpoison-sloppymove/package.nix
new file mode 100644
index 000000000000..8149e4109e17
--- /dev/null
+++ b/pkgs/by-name/ra/ratpoison-sloppymove/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libx11,
+  makeWrapper,
+  procps,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+  pname = "ratpoison-sloppymove";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "cactus-d";
+    repo = "ratpoison-sloppymove";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-l+RCOdeLAW8tg+pZDFDNpqq3pBZrf8clhnNemHjsYtc=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  buildInputs = [
+    libx11
+  ];
+
+  outputs = [
+    "out"
+  ];
+
+  strictDeps = true;
+
+  makeFlags = [ "prefix=$(out)" ];
+
+  postInstall = ''
+    wrapProgram $out/bin/ratpoison-sloppymove \
+      --prefix PATH : "${lib.makeBinPath [ procps ]}:$out/bin"
+  '';
+
+  meta = {
+    homepage = "https://github.com/cactus-d/ratpoison-sloppymove";
+    description = "Improved version of sloppy focus for Ratpoison that allows for keyboard frame switches when the rat is not in motion";
+    longDescription = ''
+      A companion program to ratpoison (https://www.nongnu.org/ratpoison/) which causes the frame focus to follow the mouse movement
+
+      An improvement on the original "Sloppy Focus" packaged with ratpoison
+
+      Implements a compromise between "rat" and "no rat" -- changes focus based on rat movement but still allows for keyboard-based focus changes too, which the original Sloppy Focus inhibited
+
+      Based on the original Sloppy Focus by Shawn Betts sabetts@vcn.bc.ca GNU General Public License
+    '';
+    license = lib.licenses.gpl3;
+    mainProgram = "ratpoison-sloppymove";
+    maintainers = [ lib.maintainers.turtley12 ];
+  };
+})
