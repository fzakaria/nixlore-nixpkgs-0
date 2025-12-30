From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apl387: init at 0-unstable-2025-12-13
Date: Tue, 30 Dec 2025 12:26:18 +0000
Message-ID: <475296.patch.6e61c8b195b9@nixpkgs.nixlore.dev>
In-Reply-To: <475296@nixpkgs.nixlore.dev>
References: <475296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475296/commits/6e61c8b195b9dfb34a8478e2478b13afc8e0b5e5
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sigmanificient <edhyjox@gmail.com>
---
 pkgs/by-name/ap/apl387/package.nix | 52 ++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/ap/apl387/package.nix

diff --git a/pkgs/by-name/ap/apl387/package.nix b/pkgs/by-name/ap/apl387/package.nix
new file mode 100644
index 000000000000..2e776e644600
--- /dev/null
+++ b/pkgs/by-name/ap/apl387/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  installFonts,
+  python3,
+  fontforge,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "apl387";
+  version = "0-unstable-2025-12-13";
+
+  src = fetchFromGitHub {
+    owner = "dyalog";
+    repo = "APL387";
+    rev = "60ff47a728ee043f878dc2ed801d53e29fcebe9d";
+    hash = "sha256-VyO+7PUYcmmhbFVAW37yvWQLUpt0K/ihA/JGmbt+4Uk=";
+  };
+
+  nativeBuildInputs = [
+    python3
+    fontforge
+    installFonts
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    ${python3.executable} script.py . "${finalAttrs.src.rev}"
+    runHook postBuild
+  '';
+
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
+  postInstall = ''
+    installFont svg $out/share/fonts/svg
+  '';
+
+  meta = {
+    homepage = "https://dyalog.github.io/APL387";
+    description = "Redrawn and extended version of Adrian Smith's classic APL385 font with clean rounded look";
+    license = lib.licenses.unlicense;
+    maintainers = [
+      lib.maintainers.sternenseemann
+      lib.maintainers.sigmanificient
+    ];
+    platforms = lib.platforms.all;
+  };
+})
