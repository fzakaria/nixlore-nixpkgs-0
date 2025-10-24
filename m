From: "Thore Sommer" <thore.sommer@tum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] intel-ipsec-mb: add package for 2.0.1
Date: Fri, 24 Oct 2025 08:51:14 +0000
Message-ID: <455170.patch.e9c0f4d15df6@nixpkgs.nixlore.dev>
In-Reply-To: <455170@nixpkgs.nixlore.dev>
References: <455170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455170/commits/e9c0f4d15df6dce7906ef13a82256525a5a6266f
X-GitHub-Login: THS-on
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel-ipsec-mb/package.nix | 41 ++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/in/intel-ipsec-mb/package.nix

diff --git a/pkgs/by-name/in/intel-ipsec-mb/package.nix b/pkgs/by-name/in/intel-ipsec-mb/package.nix
new file mode 100644
index 000000000000..b7a503daca89
--- /dev/null
+++ b/pkgs/by-name/in/intel-ipsec-mb/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nasm,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "intel-ipsec-mb";
+  version = "2.0.1";
+
+  src = fetchFromGitHub {
+    owner = "intel";
+    repo = "intel-ipsec-mb";
+    rev = "v${version}";
+    hash = "sha256-k/NoPMKbiWZ25tdomsPpv2gfhQuBHxzX6KRT1UY88Ko=";
+  };
+
+  sourceRoot = "source/lib";
+
+  nativeBuildInputs = [ nasm ];
+
+  makeFlags = [
+    "PREFIX=$(out)"
+    "NOLDCONFIG=y"
+  ];
+
+  meta = with lib; {
+    description = "Intel Multi-Buffer Crypto for IPsec Library";
+    longDescription = ''
+      Intel Multi-Buffer Crypto for IPsec Library provides software crypto
+      acceleration primarily targeting packet processing applications.
+      It supports a variety of use cases including IPsec, TLS, wireless (RAN), cable,
+      and MPEG DRM.
+    '';
+    homepage = "https://github.com/intel/intel-ipsec-mb";
+    license = licenses.bsd3;
+    platforms = [ "x86_64-linux" ];
+    maintainers = [ ];
+  };
+}
