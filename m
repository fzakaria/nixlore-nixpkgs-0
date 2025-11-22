From: "nicknb" <nicknb@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zaread: init at 0-unstable-2025-11-11
Date: Sat, 22 Nov 2025 17:25:29 +0000
Message-ID: <464049.patch.85e512b29615@nixpkgs.nixlore.dev>
In-Reply-To: <464049@nixpkgs.nixlore.dev>
References: <464049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464049/commits/85e512b2961509cc7b5d7a26a58bb75644a41f85
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zaread/package.nix | 59 ++++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/za/zaread/package.nix

diff --git a/pkgs/by-name/za/zaread/package.nix b/pkgs/by-name/za/zaread/package.nix
new file mode 100644
index 000000000000..d49a59da8c74
--- /dev/null
+++ b/pkgs/by-name/za/zaread/package.nix
@@ -0,0 +1,59 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  lib,
+  zathura,
+  libreoffice,
+  libreofficeSupport ? true,
+  md2pdf,
+  markdownSupport ? true,
+  calibre,
+  mobiSupport ? true,
+  typst,
+  typstSupport ? true,
+  makeWrapper,
+  bashNonInteractive,
+}:
+
+stdenv.mkDerivation {
+  pname = "zaread";
+  version = "0-unstable-2025-11-11";
+
+  src = fetchFromGitHub {
+    owner = "paoloap";
+    repo = "zaread";
+    rev = "d4935a72d19bf9c5c035c1363ef798574b6738e7";
+    hash = "sha256-4tqi9tvFqB5MZIEluqVmmMWH+hN1c2Jy10C1/iGI6e4=";
+  };
+
+  pathAdd = lib.makeBinPath (
+    [
+      zathura
+    ]
+    ++ lib.optionals libreofficeSupport [ libreoffice ]
+    ++ lib.optionals markdownSupport [ md2pdf ]
+    ++ lib.optionals mobiSupport [ calibre ]
+    ++ lib.optionals typstSupport [ typst ]
+  );
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ bashNonInteractive ];
+  dontBuild = true;
+
+  installPhase = ''
+    install -Dm 755 $src/zaread $out/bin/zaread
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    wrapProgram $out/bin/zaread --prefix PATH : $pathAdd
+  '';
+
+  meta = {
+    description = "Lightweight document reader";
+    homepage = "https://github.com/paoloap/zaread";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ nicknb ];
+    platforms = lib.platforms.unix;
+  };
+}
