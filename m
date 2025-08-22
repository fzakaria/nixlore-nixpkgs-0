From: "algorithmiker" <104317939+algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] tango-cpp: init at 10.1.1
Date: Fri, 22 Aug 2025 17:00:34 +0000
Message-ID: <435928.patch.a8232d04bb65@nixpkgs.nixlore.dev>
In-Reply-To: <435928@nixpkgs.nixlore.dev>
References: <435928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435928/commits/a8232d04bb65be8da7a1f599877d14adabbd9b48
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: the repo name for this is cppTango, but it is convenient to call
it tango-cpp for easier discoverability (tango-* will list all
tango-related packages).
The AUR [1] calls it tango-cpp likewise,
Debian [2] calls it libtango10.

[1]: https://aur.archlinux.org/packages/tango-database
[2]: https://packages.debian.org/sid/libtango10

Of course, the package entry can always be renamed in the future.

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/ta/tango-cpp/package.nix | 63 +++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/ta/tango-cpp/package.nix

diff --git a/pkgs/by-name/ta/tango-cpp/package.nix b/pkgs/by-name/ta/tango-cpp/package.nix
new file mode 100644
index 000000000000..4940bf661168
--- /dev/null
+++ b/pkgs/by-name/ta/tango-cpp/package.nix
@@ -0,0 +1,63 @@
+{
+  stdenv,
+  lib,
+  cmake,
+  cppzmq,
+  curl,
+  fetchFromGitLab,
+  fetchpatch,
+  libjpeg,
+  omniorb,
+  openssl,
+  opentelemetry-cpp,
+  protobuf,
+  tango-idl,
+  zeromq,
+}:
+stdenv.mkDerivation rec {
+  pname = "tango-cpp";
+  version = "10.1.1";
+
+  src = fetchFromGitLab {
+    owner = "tango-controls";
+    repo = "cppTango";
+    tag = version;
+    fetchSubmodules = true;
+    hash = "sha256-Edv7ZGnESjpuwt0Hentl0qgV2PfBgXWED7v9pUvTW0o=";
+  };
+
+  patches = [
+    # corresponds to PR https://gitlab.com/tango-controls/cppTango/-/merge_requests/1525
+    (fetchpatch {
+      url = "https://gitlab.com/tango-controls/cppTango/-/commit/66bd2d9deb79fb557eb2314376f9559e7476d3a1.patch";
+      hash = "sha256-ZUcBS4apVfXmXKnpGOQJ9DF8t79qJ2yqKXwaseiOC6U=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    cppzmq
+    tango-idl
+  ];
+
+  buildInputs = [
+    curl
+    libjpeg
+    omniorb
+    openssl
+    (opentelemetry-cpp.override {
+      enableGrpc = true;
+      enableHttp = true;
+    })
+    protobuf
+    zeromq
+  ];
+
+  meta = {
+    description = "Tango Distributed Control System - C++ library";
+    homepage = "https://gitlab.com/tango-controls/cppTango";
+    license = lib.licenses.lgpl3;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.gilice ];
+  };
+}
