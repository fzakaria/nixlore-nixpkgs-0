From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onenetd: init at 13
Date: Tue, 01 Dec 2026 05:55:25 +0000
Message-ID: <595955.patch.69ee6156fe0a@nixpkgs.nixlore.dev>
In-Reply-To: <595955@nixpkgs.nixlore.dev>
References: <595955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595955/commits/69ee6156fe0ac8891a384deea2b8cc12bae16b8a
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onenetd/package.nix | 41 +++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/on/onenetd/package.nix

diff --git a/pkgs/by-name/on/onenetd/package.nix b/pkgs/by-name/on/onenetd/package.nix
new file mode 100644
index 000000000000..36dcc063bda6
--- /dev/null
+++ b/pkgs/by-name/on/onenetd/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  python3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "onenetd";
+  version = "13";
+
+  src = fetchurl {
+    url = "https://offog.org/files/onenetd-${finalAttrs.version}.tar.gz";
+    hash = "sha256-m7fpnvOoibMgbQkVa9umOR+Z3LwbC8OGJVpsPgFA71g=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  postPatch = ''
+    patchShebangs test-onenetd
+  '';
+
+  # configure enables the test suite (WITH_TESTS) when it finds python3
+  nativeCheckInputs = [ python3 ];
+  doCheck = true;
+
+  # Test open sockets on localhost
+  __darwinAllowLocalNetworking = true;
+
+  enableParallelBuilding = true;
+
+  meta = {
+    description = "Single-server inetd replacement";
+    homepage = "https://offog.org/code/onenetd/";
+    mainProgram = "onenetd";
+    license = with lib.licenses; [ isc ];
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ castorNova2 ];
+  };
+})
