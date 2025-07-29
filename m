From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpkgs-committer: init at 0-unstable-2024-07-09
Date: Tue, 29 Jul 2025 16:32:22 +0000
Message-ID: <429404.patch.bdfd88d6f830@nixpkgs.nixlore.dev>
In-Reply-To: <429404@nixpkgs.nixlore.dev>
References: <429404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429404/commits/bdfd88d6f8301d5446129336a46cd5f5a325c3dc
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ni/nixpkgs-committer/package.nix | 52 +++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/ni/nixpkgs-committer/package.nix

diff --git a/pkgs/by-name/ni/nixpkgs-committer/package.nix b/pkgs/by-name/ni/nixpkgs-committer/package.nix
new file mode 100644
index 000000000000..b135d5a799b6
--- /dev/null
+++ b/pkgs/by-name/ni/nixpkgs-committer/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  bashNonInteractive,
+  gh,
+  makeWrapper,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "nixpkgs-committer";
+  version = "0-unstable-2024-07-09";
+
+  src = fetchurl {
+    # latest commit to gist
+    url = "https://gist.githubusercontent.com/lorenzleutgeb/239214f1d60b1cf8c79e7b0dc0483deb/raw/2d9f486711177fc3de26e109cefac15b85e42456/committer-progress.sh";
+    hash = "sha256-Fwf6Qb5+uznKgy5PHHZmzYfbqxGBX8KBNg3R2/N8uas=";
+  };
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildInputs = [ bashNonInteractive ];
+
+  dontConfigure = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm0755 ${src} ${placeholder "out"}/bin/nixpkgs-committer
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    wrapProgram ${placeholder "out"}/bin/nixpkgs-committer \
+      --prefix PATH ":" ${
+        lib.makeBinPath [
+          gh
+        ]
+      }
+  '';
+
+  meta = {
+    homepage = "https://gist.github.com/lorenzleutgeb/239214f1d60b1cf8c79e7b0dc0483deb";
+    description = "Simple shell script to detect nixpkgs commit progress";
+    mainProgram = "nixpkgs-committer";
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+    platforms = lib.platforms.unix;
+  };
+}
