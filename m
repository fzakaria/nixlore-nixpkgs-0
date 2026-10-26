From: "JohnSmith-dink" <184856902+JohnSmith-dink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kaltsit-cursors: init at 1.0.0
Date: Mon, 26 Oct 2026 04:56:45 +0000
Message-ID: <579084.patch.8fbc0b6d82b6@nixpkgs.nixlore.dev>
In-Reply-To: <579084@nixpkgs.nixlore.dev>
References: <579084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579084/commits/8fbc0b6d82b615a4be95e1507555532e6ba84c0a
X-GitHub-Login: JohnSmith-dink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/ka/kaltsit-cursors/package.nix | 64 +++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/ka/kaltsit-cursors/package.nix

diff --git a/pkgs/by-name/ka/kaltsit-cursors/package.nix b/pkgs/by-name/ka/kaltsit-cursors/package.nix
new file mode 100644
index 000000000000..38fd7938e1a5
--- /dev/null
+++ b/pkgs/by-name/ka/kaltsit-cursors/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  python3,
+  libxcursor,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "kaltsit-cursors";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "JohnSmith-dink";
+    repo = "kaltsit-cursors";
+    rev = "7ef139a6210fd8eb03d0296b624d71eaa3120589";
+    hash = "sha256-SzFWd9ZWsw5QpLSyg0FvliRMJlQix2sC8yawdrkJts8=";
+  };
+
+  nativeBuildInputs = [ (python3.withPackages (ps: [ ps.pillow ])) ];
+
+  nativeCheckInputs = [ libxcursor ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    python3 tools/build_theme.py --output build/Kaltsit
+
+    runHook postBuild
+  '';
+
+  doCheck = true;
+
+  checkPhase = ''
+    runHook preCheck
+
+    export XCURSOR_TEST_LIBRARY="${lib.getLib libxcursor}/lib/libXcursor.so.1"
+    python3 -m unittest discover -s tests -v
+
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/share/icons"
+    cp -r build/Kaltsit "$out/share/icons/Kaltsit"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Animated Arknights Kal'tsit Xcursor theme";
+    homepage = "https://github.com/JohnSmith-dink/kaltsit-cursors";
+    # The original cursor artwork has a specific non-commercial permission grant.
+    # The conversion tools are MIT licensed; see LICENSE and LICENSE-MIT upstream.
+    license = with lib.licenses; [
+      mit
+      unfree
+    ];
+    maintainers = [ lib.maintainers.JohnSmith-dink ];
+    platforms = lib.platforms.linux;
+  };
+}
