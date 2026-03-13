From: "MeckeDev" <crafted.mecke@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] cs2-chat-translator: init at 0.1.0
Date: Fri, 13 Mar 2026 20:17:38 +0000
Message-ID: <499663.patch.eed263c18482@nixpkgs.nixlore.dev>
In-Reply-To: <499663@nixpkgs.nixlore.dev>
References: <499663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499663/commits/eed263c1848241fffdf1200bc74aaaa8b881dd49
X-GitHub-Login: MeckeDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cs/cs2-chat-translator/package.nix        | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/cs/cs2-chat-translator/package.nix

diff --git a/pkgs/by-name/cs/cs2-chat-translator/package.nix b/pkgs/by-name/cs/cs2-chat-translator/package.nix
new file mode 100644
index 000000000000..02c82572cd69
--- /dev/null
+++ b/pkgs/by-name/cs/cs2-chat-translator/package.nix
@@ -0,0 +1,43 @@
+{ lib, buildNpmPackage, fetchFromGitHub, nodejs_20, xdotool }:
+
+buildNpmPackage {
+  pname = "cs2-chat-translator";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner  = "MeckeDev";
+    repo   = "cs2-chat-translator";
+    rev    = "main";  # besser: Tag wie v0.1.0, wenn du einen setzt
+    sha256 = "sha256-KgWLpuUe4vyTNS89NnN2GtQsyGraCMuKgv91zNPdVoQ=";
+  };
+
+  npmDepsHash = "sha256-P4NEXFda+U1V6NXL9dv2H0uEcwbV8jKgpWorP8vRB68=";
+
+  nodejs = nodejs_20;
+  buildInputs = [ xdotool ];
+
+  dontNpmBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/node_modules/cs2-chat-translator
+    mkdir -p $out/bin
+
+    cp -r . $out/lib/node_modules/cs2-chat-translator
+
+    ln -s $out/lib/node_modules/cs2-chat-translator/bin/cs2-chat-translator.js \
+          $out/bin/cs2-chat-translator
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "CS2 chat translator (Node.js + xdotool + google-translate-api-x).";
+    homepage    = "https://github.com/MeckeDev/cs2-chat-translator";
+    license     = licenses.mit;
+    platforms   = platforms.linux;
+    # optional, wenn du dich als Maintainer in nixpkgs einträgst:
+    # maintainers = with maintainers; [ meckeDev ];
+  };
+}
