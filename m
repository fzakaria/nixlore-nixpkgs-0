From: "nukdokplex" <nukdokplex@nukdokplex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.rememberwindowpositions: init at 6.0.0
Date: Fri, 08 May 2026 06:09:42 +0000
Message-ID: <517939.patch.02ead63c72ea@nixpkgs.nixlore.dev>
In-Reply-To: <517939@nixpkgs.nixlore.dev>
References: <517939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517939/commits/02ead63c72ea7da133202a62757ffd64855c8a44
X-GitHub-Login: nukdokplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rememberwindowpositions/default.nix       | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/kde/third-party/rememberwindowpositions/default.nix

diff --git a/pkgs/kde/third-party/rememberwindowpositions/default.nix b/pkgs/kde/third-party/rememberwindowpositions/default.nix
new file mode 100644
index 000000000000..11e0301e4a7c
--- /dev/null
+++ b/pkgs/kde/third-party/rememberwindowpositions/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+
+  zip,
+  kwin,
+  kpackage,
+  ...
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rememberwindowpositions";
+  version = "6.0.0";
+
+  src = fetchFromGitHub {
+    owner = "rxappdev";
+    repo = "RememberWindowPositions";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dZGwtW9IGAsXj6mbek6oYNWquv6Da6vXw03a1wAPAzo=";
+  };
+
+  buildInputs = [
+    kpackage
+    zip
+  ];
+
+  nativeBuildInputs = [
+    kwin
+  ];
+
+  buildFlags = [ "build" ];
+  dontWrapQtApps = true;
+
+  installPhase = ''
+    runHook preInstall
+    kpackagetool6 --type=KWin/Script --install rememberwindowpositions.kwinscript --packageroot=$out/share/kwin/scripts
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Remember window positions for apps in KDE Plasma 6+. Especially useful for multi-window applications such as browsers.";
+    homepage = "https://github.com/rxappdev/RememberWindowPositions";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ nukdokplex ];
+    platforms = lib.platforms.all;
+  };
+})
