From: "rnhmjoj" <rnhmjoj@eurofusion.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] libp2p: init at unstable-2026-06-05
Date: Wed, 07 Oct 2026 07:01:03 +0000
Message-ID: <571200.patch.c306c13daf86@nixpkgs.nixlore.dev>
In-Reply-To: <571200@nixpkgs.nixlore.dev>
References: <571200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571200/commits/c306c13daf86a18bfb690f3df3890c44610c2f7f
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libp2p/package.nix | 51 ++++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/li/libp2p/package.nix

diff --git a/pkgs/by-name/li/libp2p/package.nix b/pkgs/by-name/li/libp2p/package.nix
new file mode 100644
index 000000000000..fbe7a40624fc
--- /dev/null
+++ b/pkgs/by-name/li/libp2p/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libp2p";
+  version = "unstable-2026-06-05";
+
+  src = fetchFromGitHub {
+    owner = "sekrit-twc";
+    repo = "libp2p";
+    rev = "869fa993041f9f3af7d9ac8b10158920c6ddce66";
+    sha256 = "sha256-84mCTO8MFWAcQ5WVC5W5w1a7caBQnMZ3pfRF6PbuSZg";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail 'p2p_api.o' 'p2p_api.o v210.o'
+  '';
+
+  postBuild = ''
+    cat > libp2p.pc <<EOF
+    Name: libp2p
+    Description: Pack/unpack pixels
+    Version: ${finalAttrs.version}
+    Libs: -L$out/lib -lp2p
+    Cflags: -I$out/include
+    EOF
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dt "$out/lib" libp2p.a
+    install -Dt "$out/include" *.h
+    install -Dt "$out/lib/pkgconfig" *.pc
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Pack/unpack pixels";
+    homepage = "https://github.com/sekrit-twc/libp2p";
+    license = lib.licenses.wtfpl;
+    platforms = with lib.platforms; unix ++ windows;
+    maintainers = with lib.maintainers; [ rnhmjoj ];
+  };
+})
