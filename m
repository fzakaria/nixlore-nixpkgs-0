From: "cxinu" <cxinu.main@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boomer: init at 0.0.1
Date: Fri, 19 Jun 2026 12:42:51 +0000
Message-ID: <533284.patch.3b10e5c05bf6@nixpkgs.nixlore.dev>
In-Reply-To: <533284@nixpkgs.nixlore.dev>
References: <533284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533284/commits/3b10e5c05bf62af67acba4622b310be1b077b2ec
X-GitHub-Login: cxinu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix    |  6 +++
 pkgs/by-name/bo/boomer/package.nix | 82 ++++++++++++++++++++++++++++++
 2 files changed, 88 insertions(+)
 create mode 100644 pkgs/by-name/bo/boomer/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8a4e9c3db29c..474490a1d949 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5835,6 +5835,12 @@
     githubId = 16950437;
     name = "cwyc";
   };
+  cxinu = {
+    email = "cxinu.main@protonmail.com";
+    github = "cxinu";
+    githubId = 72374438;
+    name = "cxinu";
+  };
   cybardev = {
     name = "Sheikh";
     github = "cybardev";
diff --git a/pkgs/by-name/bo/boomer/package.nix b/pkgs/by-name/bo/boomer/package.nix
new file mode 100644
index 000000000000..a562375c97c6
--- /dev/null
+++ b/pkgs/by-name/bo/boomer/package.nix
@@ -0,0 +1,82 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  nim,
+  pkg-config,
+  makeWrapper,
+  wayland,
+  wayland-protocols,
+  libGL,
+  grim,
+}:
+
+let
+  x11-nim = fetchFromGitHub {
+    owner = "nim-lang";
+    repo = "x11";
+    rev = "1.2";
+    sha256 = "sha256-jBNsv8meDvF2ySKewbA+rF2XS+gqydZUl1xhEevD15o=";
+  };
+
+  opengl-nim = fetchFromGitHub {
+    owner = "nim-lang";
+    repo = "opengl";
+    rev = "1.2.9";
+    sha256 = "sha256-v3bMDobYQZqX0anBFIUfZx5q5/vxTHO6PDtKQlf5mgU=";
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "boomer";
+  version = "0.0.1";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "cxinu";
+    repo = "zoomer";
+    rev = "v${version}";
+    hash = "sha256-oYDTvqUDw1UwzINQl32xQEUN8anZs3TbJ5qHvgC1k6k=";
+  };
+
+  nativeBuildInputs = [
+    nim
+    pkg-config
+    makeWrapper
+  ];
+
+  buildInputs = [
+    wayland
+    wayland-protocols
+    libGL
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    export HOME=$TMPDIR
+    nim -p:${x11-nim}/ -p:${opengl-nim}/src -d:release -d:wayland c src/boomer.nim
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dt $out/bin src/boomer
+    install -Dm644 LICENSE -t $out/share/licenses/${pname}/
+    install -Dm644 README.md -t $out/share/doc/${pname}/
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    wrapProgram $out/bin/boomer \
+      --prefix PATH : ${lib.makeBinPath [ grim ]}
+  '';
+
+  meta = with lib; {
+    description = "A zooming tool for Linux, Wayland port of tsoding's boomer.";
+    homepage = "https://github.com/cxinu/zoomer";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ cxinu ];
+  };
+}
