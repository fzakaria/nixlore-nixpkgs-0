From: "andy5995" <arch_stanton5995@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dealers-choice: init at 0.0.15
Date: Tue, 14 Apr 2026 10:33:25 +0000
Message-ID: <509887.patch.3ffd81949163@nixpkgs.nixlore.dev>
In-Reply-To: <509887@nixpkgs.nixlore.dev>
References: <509887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509887/commits/3ffd8194916395350d8b6665b9560c430a1f934c
X-GitHub-Login: andy5995
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/dealers-choice/package.nix | 69 ++++++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/de/dealers-choice/package.nix

diff --git a/pkgs/by-name/de/dealers-choice/package.nix b/pkgs/by-name/de/dealers-choice/package.nix
new file mode 100644
index 000000000000..4976a4adf983
--- /dev/null
+++ b/pkgs/by-name/de/dealers-choice/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  testers,
+  meson,
+  ninja,
+  pkg-config,
+  gettext,
+  canfigger,
+  pcg_c,
+  SDL2,
+  SDL2_ttf,
+  SDL2_image,
+  protobufc,
+  libsodium,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dealers-choice";
+  version = "0.0.15";
+
+  src = fetchFromGitHub {
+    owner = "Dealer-s-Choice";
+    repo = "dealers-choice";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2x/nm6NTnQ6tVbQPJOJs+GIwa4Xh2n/e3Kwu0PaBy/Y=";
+    fetchSubmodules = false;
+  };
+
+  postPatch = ''
+    substituteInPlace src/graphics.h \
+      --replace-fail '#include <SDL_image.h>' '#include <SDL2/SDL_image.h>'
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    canfigger
+    pcg_c
+    SDL2
+    SDL2_ttf
+    SDL2_image
+    protobufc
+    libsodium
+  ]
+  ++ lib.optional stdenv.hostPlatform.isDarwin gettext;
+
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+  };
+
+  meta = {
+    description = "Online Multiplayer Stud and Draw Poker, Texas Hold'em and Omaha";
+    homepage = "https://dealer-s-choice.github.io/";
+    changelog = "https://github.com/Dealer-s-Choice/dealers-choice/blob/v${finalAttrs.version}/ChangeLog";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ andy5995 ];
+    platforms = lib.platforms.all;
+    mainProgram = "dealers-choice";
+  };
+})
