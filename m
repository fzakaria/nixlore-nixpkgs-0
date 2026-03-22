From: "Gary Guo" <gary@garyguo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] herdtools7: init at 7.58
Date: Sun, 22 Mar 2026 14:02:50 +0000
Message-ID: <502217.patch.57ba93e41316@nixpkgs.nixlore.dev>
In-Reply-To: <502217@nixpkgs.nixlore.dev>
References: <502217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502217/commits/57ba93e41316edd3e4d5f5a4e0bcaf5f9daa76dc
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/herdtools7/package.nix | 52 ++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/he/herdtools7/package.nix

diff --git a/pkgs/by-name/he/herdtools7/package.nix b/pkgs/by-name/he/herdtools7/package.nix
new file mode 100644
index 000000000000..ad2146819d4c
--- /dev/null
+++ b/pkgs/by-name/he/herdtools7/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  fetchFromGitHub,
+  ocamlPackages,
+  python3,
+}:
+
+ocamlPackages.buildDunePackage rec {
+  pname = "herdtools7";
+  version = "7.58";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "herd";
+    repo = "herdtools7";
+    rev = version;
+    hash = "sha256-0+tyzuEPji/mCsN6ez4C+iJz5IroV3zAjVsbgG6lPJo=";
+  };
+
+  nativeBuildInputs = [
+    python3
+    ocamlPackages.menhir
+  ];
+
+  propagatedBuildInputs = with ocamlPackages; [
+    menhirLib
+    zarith
+  ];
+
+  env = {
+    DUNE_CACHE = "disabled";
+  };
+
+  preBuild = ''
+    ./version-gen.sh $out
+  '';
+
+  postInstall = ''
+    mkdir -p $out/share/herdtools7
+    cp -r herd/libdir $out/share/herdtools7/herd
+    cp -r litmus/libdir $out/share/herdtools7/litmus
+    cp -r jingle/libdir $out/share/herdtools7/jingle
+  '';
+
+  meta = {
+    homepage = "https://github.com/herd/herdtools7";
+    description = "The Herd toolsuite to deal with .cat memory models";
+    license = lib.licenses.cecill-b;
+    maintainers = with lib.maintainers; [ garyguo ];
+  };
+}
