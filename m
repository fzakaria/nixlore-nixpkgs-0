From: =?utf-8?q?=C5=A0t=C4=9Bp=C3=A1n_Beran?= <beranstepan@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ur-rtde: init at 1.6.0
Date: Wed, 25 Feb 2026 21:25:48 +0000
Message-ID: <494157.patch.2471d35ed9a0@nixpkgs.nixlore.dev>
In-Reply-To: <494157@nixpkgs.nixlore.dev>
References: <494157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494157/commits/2471d35ed9a0dd4ec7ed197f0ba4202f0fae4df9
X-GitHub-Login: stepisptr-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ur/ur-rtde/package.nix | 36 +++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ur/ur-rtde/package.nix

diff --git a/pkgs/by-name/ur/ur-rtde/package.nix b/pkgs/by-name/ur/ur-rtde/package.nix
new file mode 100644
index 000000000000..a3c5473e6791
--- /dev/null
+++ b/pkgs/by-name/ur/ur-rtde/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  cmake,
+  boost183,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "ur-rtde";
+  version = "1.6.0";
+
+  src = fetchFromGitLab {
+    owner = "sdurobotics";
+    repo = "ur_rtde";
+    rev = "v${version}";
+    fetchSubmodules = true;
+    hash = "sha256-Aj/+XVlcjloNctf4lUU2Rb+Zu+GkzckqHdAZGvyIqZQ=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ boost183 ];
+
+  cmakeFlags = [
+    "-DPYTHON_BINDINGS=OFF"
+  ];
+
+  meta = with lib; {
+    description = "A C++ interface for controlling and receiving data from a UR robot using the Real-Time Data Exchange (RTDE) interface";
+    homepage = "https://gitlab.com/sdurobotics/ur_rtde";
+    license = licenses.mit;
+    maintainers = with maintainers; [ stepisptr-t ];
+    platforms = platforms.all;
+  };
+}
