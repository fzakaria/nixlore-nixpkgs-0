From: "Henri Menke" <henri@henrimenke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atto: init at 11.0-unstable-2026-10-26
Date: Fri, 30 Oct 2026 08:12:26 +0000
Message-ID: <580825.patch.6d00634f5d00@nixpkgs.nixlore.dev>
In-Reply-To: <580825@nixpkgs.nixlore.dev>
References: <580825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580825/commits/6d00634f5d00ea23ed1a16febe4bbcb79d05b32c
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atto/package.nix | 63 ++++++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/at/atto/package.nix

diff --git a/pkgs/by-name/at/atto/package.nix b/pkgs/by-name/at/atto/package.nix
new file mode 100644
index 000000000000..af9a5f2701f8
--- /dev/null
+++ b/pkgs/by-name/at/atto/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  fetchcvs,
+  ncurses,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "atto";
+  version = "1.22-unstable-2026-10-29"; # VERSION 1.22 from header.h
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchcvs {
+    cvsRoot = ":pserver:anoncvs@anoncvs.NetBSD.org:/cvsroot";
+    module = "src/usr.bin/atto";
+    date = "2026-10-30"; # Corresponds to 00:00 UTC, so choose the day after the commit date
+    hash = "sha256-x/d4TRzkcysh6DL8LgoRAIF+c6A/uGsWW1sm5o0Tmp0=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/usr.bin/atto";
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  buildInputs = [ ncurses ];
+
+  env.NIX_CFLAGS_COMPILE =
+    if stdenv.hostPlatform.isDarwin then "-D_DARWIN_C_SOURCE" else "-D_DEFAULT_SOURCE";
+
+  buildPhase = ''
+    runHook preBuild
+    $CC $CFLAGS $LDFLAGS *.c -o atto -lncursesw
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 atto -t $out/bin
+    install -Dm644 atto.1 -t $man/share/man/man1
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    # atto -h prints the usage but exits with 1
+    ($out/bin/atto -h || true) 2>&1 | grep -F 'usage:'
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "Smallest functional Emacs in less than 2000 lines of C";
+    homepage = "https://man.netbsd.org/atto.1";
+    license = lib.licenses.publicDomain;
+    maintainers = with lib.maintainers; [ hmenke ];
+    mainProgram = "atto";
+    platforms = lib.platforms.unix;
+  };
+})
