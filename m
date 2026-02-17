From: "Evan Hatch" <evan@evanhatch.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] greptimedb: init at 1.0.0-rc.1
Date: Tue, 17 Feb 2026 23:48:29 +0000
Message-ID: <491552.patch.c7a968423acc@nixpkgs.nixlore.dev>
In-Reply-To: <491552@nixpkgs.nixlore.dev>
References: <491552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491552/commits/c7a968423accbdf578cc6afc2cdce6660fa90bb3
X-GitHub-Login: evanlhatch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        |  5 +++
 pkgs/by-name/gr/greptimedb/package.nix | 49 ++++++++++++++++++++++++++
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/gr/greptimedb/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 78d533137616..c525a62fad6b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7513,6 +7513,11 @@
     githubId = 1847524;
     name = "Evan Stoll";
   };
+  evanlhatch = {
+    github = "evanlhatch";
+    githubId = 44220750;
+    name = "Evan Hatch";
+  };
   evanrichter = {
     email = "evanjrichter@gmail.com";
     github = "evanrichter";
diff --git a/pkgs/by-name/gr/greptimedb/package.nix b/pkgs/by-name/gr/greptimedb/package.nix
new file mode 100644
index 000000000000..7fa2b1c60031
--- /dev/null
+++ b/pkgs/by-name/gr/greptimedb/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  openssl,
+  zlib,
+  zstd,
+  ...
+}:
+stdenv.mkDerivation rec {
+  pname = "greptimedb";
+  version = "1.0.0-rc.1";
+
+  src = fetchurl {
+    url = "https://github.com/GreptimeTeam/greptimedb/releases/download/v${version}/greptime-linux-amd64-v${version}.tar.gz";
+    hash = "sha256-xitwxtDeWe/xSlOKVZPKaSe5hKTiFavjiyjFCwVvdTE=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    openssl
+    zlib
+    zstd
+    stdenv.cc.cc.lib
+  ];
+
+  sourceRoot = "greptime-linux-amd64-v${version}";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    install -m755 greptime $out/bin/greptime
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Cloud-native, unified observability database for metrics, logs and traces";
+    homepage = "https://greptime.com";
+    license = licenses.asl20;
+    platforms = platforms.linux;
+    mainProgram = "greptime";
+  };
+}
