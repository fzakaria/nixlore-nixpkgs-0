From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kcc: remove leftover files
Date: Fri, 18 Jul 2025 13:32:12 +0000
Message-ID: <426382.patch.5856066e1248@nixpkgs.nixlore.dev>
In-Reply-To: <426382@nixpkgs.nixlore.dev>
References: <426382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426382/commits/5856066e1248a59fbb84d8547081837b3a1e1c20
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/kcc/default.nix | 48 ----------------------
 1 file changed, 48 deletions(-)
 delete mode 100644 pkgs/applications/graphics/kcc/default.nix

diff --git a/pkgs/applications/graphics/kcc/default.nix b/pkgs/applications/graphics/kcc/default.nix
deleted file mode 100644
index 4806bfefd9a3..000000000000
--- a/pkgs/applications/graphics/kcc/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchPypi,
-  libsForQt5,
-  p7zip,
-  archiveSupport ? true,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "kcc";
-  version = "5.5.1";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit version;
-    pname = "KindleComicConverter";
-    sha256 = "5dbee5dc5ee06a07316ae5ebaf21ffa1970094dbae5985ad735e2807ef112644";
-  };
-
-  nativeBuildInputs = [ libsForQt5.wrapQtAppsHook ];
-
-  propagatedBuildInputs = with python3Packages; [
-    pillow
-    pyqt5
-    psutil
-    python-slugify
-    raven
-  ];
-
-  qtWrapperArgs = lib.optionals archiveSupport [
-    "--prefix"
-    "PATH"
-    ":"
-    "${lib.makeBinPath [ p7zip ]}"
-  ];
-
-  postFixup = ''
-    wrapProgram $out/bin/kcc "''${qtWrapperArgs[@]}"
-  '';
-
-  meta = with lib; {
-    description = "Python app to convert comic/manga files or folders to EPUB, Panel View MOBI or E-Ink optimized CBZ";
-    homepage = "https://github.com/ciromattia/kcc";
-    license = licenses.isc;
-    maintainers = with maintainers; [ dawidsowa ];
-  };
-}
