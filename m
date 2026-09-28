From: "jaiganesh6999" <jaiganesh6999@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] seowebchecker: init at 1.0.1
Date: Mon, 28 Sep 2026 15:13:59 +0000
Message-ID: <567907.patch.122ea04983d9@nixpkgs.nixlore.dev>
In-Reply-To: <567907@nixpkgs.nixlore.dev>
References: <567907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567907/commits/122ea04983d9050bcbe5be891e298640a8eeb4bd
X-GitHub-Login: jaiganesh6999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seowebchecker/package.nix | 42 +++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/se/seowebchecker/package.nix

diff --git a/pkgs/by-name/se/seowebchecker/package.nix b/pkgs/by-name/se/seowebchecker/package.nix
new file mode 100644
index 000000000000..ea2472ed6345
--- /dev/null
+++ b/pkgs/by-name/se/seowebchecker/package.nix
@@ -0,0 +1,42 @@
+{ lib
+, stdenv
+, fetchurl
+, nodejs
+, makeWrapper
+}:
+
+stdenv.mkDerivation rec {
+  pname = "seowebchecker";
+  version = "1.0.1";
+
+  src = fetchurl {
+    url = "https://registry.npmjs.org/seowebchecker-seoaudit-sdk/-/seowebchecker-seoaudit-sdk-${version}.tgz";
+    hash = "sha256-H3hEyGxih/yqehSVCPNT3updPN8kuHeHBPp4Th0fLFE=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ nodejs ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/node_modules/seowebchecker-seoaudit-sdk $out/bin
+    cp -r * $out/lib/node_modules/seowebchecker-seoaudit-sdk/
+
+    makeWrapper ${nodejs}/bin/node $out/bin/seowebchecker \
+      --add-flags "$out/lib/node_modules/seowebchecker-seoaudit-sdk/bin/cli.js"
+
+    ln -s $out/bin/seowebchecker $out/bin/seowebchecker-audit
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Lightweight website SEO audit tool and CLI by SEOWebChecker";
+    homepage = "https://seowebchecker.com/";
+    license = licenses.mit;
+    maintainers = [ ];
+    mainProgram = "seowebchecker";
+    platforms = platforms.all;
+  };
+}
