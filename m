From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ascii-patrol: init at 1.7-unstable-2022-05-02
Date: Sat, 27 Sep 2025 13:21:15 +0000
Message-ID: <446642.patch.90d9940df267@nixpkgs.nixlore.dev>
In-Reply-To: <446642@nixpkgs.nixlore.dev>
References: <446642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446642/commits/90d9940df26762b6f89cb8d9029c0ad0a22ddc5f
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/ascii-patrol/package.nix | 68 ++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/as/ascii-patrol/package.nix

diff --git a/pkgs/by-name/as/ascii-patrol/package.nix b/pkgs/by-name/as/ascii-patrol/package.nix
new file mode 100644
index 000000000000..67c10fa62c6d
--- /dev/null
+++ b/pkgs/by-name/as/ascii-patrol/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libX11,
+  libXi,
+  libpulseaudio,
+  curl,
+  makeWrapper,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ascii-patrol";
+  version = "1.7-unstable-2022-05-02";
+
+  src = fetchFromGitHub {
+    owner = "msokalski";
+    repo = "ascii-patrol";
+    rev = "bd3bd7c4eebddc90c3aa793b14b4a9ff11b2637c";
+    hash = "sha256-0AuZE9s8BJ6QflF0vZ9BN707sT0k/mWc8QYlUAu2lII=";
+  };
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail "-L/usr/X11/lib " ""
+  '';
+
+  strictDeps = true;
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [
+    libX11
+    libXi
+    libpulseaudio
+  ];
+
+  makeFlags = [
+    "CXX=${stdenv.cc.targetPrefix}c++"
+    "LD=${stdenv.cc.targetPrefix}c++"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 asciipat -t $out/bin
+    install -Dm644 asciipat.psf -t $out/share/ascii-patrol
+
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    wrapProgram $out/bin/asciipat \
+      --prefix PATH : ${lib.makeBinPath [ curl ]}
+  '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Moon Patrol inspired ASCII game";
+    homepage = "https://ascii-patrol.com";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "asciipat";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ Zaczero ];
+  };
+})
