From: "Philipp Middendorf" <philipp.middendorf@desy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asapo-client: init at 25.03.0
Date: Tue, 16 Sep 2025 14:01:42 +0000
Message-ID: <443444.patch.b7d498fa3202@nixpkgs.nixlore.dev>
In-Reply-To: <443444@nixpkgs.nixlore.dev>
References: <443444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443444/commits/b7d498fa3202b40453b748b30c7aceda55e4bcda
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asapo-client/package.nix | 56 ++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/as/asapo-client/package.nix

diff --git a/pkgs/by-name/as/asapo-client/package.nix b/pkgs/by-name/as/asapo-client/package.nix
new file mode 100644
index 000000000000..72f9b4948c48
--- /dev/null
+++ b/pkgs/by-name/as/asapo-client/package.nix
@@ -0,0 +1,56 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  cmake,
+  curl,
+  rapidjson,
+  rdkafka,
+  mongoc,
+  cyrus_sasl,
+  python3,
+}:
+stdenv.mkDerivation rec {
+  pname = "asapo-client";
+  version = "25.03.0";
+  src = fetchurl {
+    url = "https://gitlab.desy.de/asapo/asapo/-/archive/${version}/asapo-${version}.tar.gz";
+    hash = "sha256-DzqjHU4iqunrPTNV22D7FHZTBNzTh1A75qxfc2/VHBE=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    curl
+    rdkafka
+    mongoc
+    cyrus_sasl
+    python3
+  ];
+
+  cmakeFlags = [
+    "-DBUILD_PYTHON=OFF"
+    "-DBUILD_CLIENTS_ONLY=ON"
+  ];
+
+  preConfigure = ''
+    export CI_COMMIT_REF_NAME=${version}
+    export CI_COMMIT_TAG=${version}
+  '';
+
+  # The bundled rapidjson doesn't compile with gcc-14 and higher.
+  postPatch = ''
+    rm -r 3d_party/rapidjson/include/rapidjson
+    cp -R ${rapidjson}/include 3d_party/rapidjson
+  '';
+
+  meta = with lib; {
+    description = "Middleware platform for high-performance data analysis";
+    homepage = "https://gitlab.desy.de/asapo/asapo";
+    changelog = "https://gitlab.desy.de/asapo/asapo/-/blob/develop/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ pmiddend ];
+    platforms = platforms.linux;
+  };
+
+}
