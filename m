From: "Abdullah Imad" <me@imad.nyc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] genalyzer: init at 0.1.2
Date: Fri, 06 Feb 2026 19:31:08 +0000
Message-ID: <487734.patch.fd3ec93df7d0@nixpkgs.nixlore.dev>
In-Reply-To: <487734@nixpkgs.nixlore.dev>
References: <487734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487734/commits/fd3ec93df7d081e963f4286dd99bf14fb0ef004d
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/genalyzer/package.nix | 39 +++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/ge/genalyzer/package.nix

diff --git a/pkgs/by-name/ge/genalyzer/package.nix b/pkgs/by-name/ge/genalyzer/package.nix
new file mode 100644
index 000000000000..706ebdcbf8dd
--- /dev/null
+++ b/pkgs/by-name/ge/genalyzer/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  fftw,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "genalyzer";
+  version = "0.1.2";
+
+  src = fetchFromGitHub {
+    owner = "analogdevicesinc";
+    repo = "genalyzer";
+    tag = "v${version}";
+    hash = "sha256-3yrqUrMx5szhb6T+U2sYETEYFx8Qo6huSMC311QFLlo=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ fftw ];
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "DESTINATION /usr/local/lib" "DESTINATION lib"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Library for computing RF performance metrics in data converters";
+    homepage = "https://github.com/analogdevicesinc/genalyzer";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ imadnyc ];
+    platforms = lib.platforms.linux;
+  };
+}
