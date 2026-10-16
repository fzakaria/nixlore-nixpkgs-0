From: =?utf-8?q?O=C4=9Fuzhan_=C3=96zkaya?= <ozkaya.ogzhn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asap-font: init at 3.0-unstable-2026-03-21
Date: Fri, 16 Oct 2026 16:07:25 +0000
Message-ID: <574892.patch.f67730e509c6@nixpkgs.nixlore.dev>
In-Reply-To: <574892@nixpkgs.nixlore.dev>
References: <574892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574892/commits/f67730e509c6393f076e92ad74d88c79f50c5adc
X-GitHub-Login: ozozka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asap-font/package.nix | 48 +++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/as/asap-font/package.nix

diff --git a/pkgs/by-name/as/asap-font/package.nix b/pkgs/by-name/as/asap-font/package.nix
new file mode 100644
index 000000000000..7ae1953fd754
--- /dev/null
+++ b/pkgs/by-name/as/asap-font/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  installFonts,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "asap-font";
+  version = "3.0-unstable-2026-03-21";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "Omnibus-Type";
+    repo = "Asap";
+    rev = "ca471c0ccf90a5c66155d4bcaa020859804ffd00";
+    hash = "sha256-Z1c2G6Q5hmn+neF6fE0N5pgszha5pfmXFtP5HkhO4uQ=";
+  };
+
+  postPatch = ''
+    rm -r old-files
+  '';
+
+  dontBuild = true;
+  dontConfigure = true;
+
+  nativeBuildInputs = [ installFonts ];
+
+  installPhase = ''
+    runHook preInstall
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/Omnibus-Type/Asap";
+    description = "Contemporary sans-serif family with subtle rounded corners";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ ozozka ];
+  };
+}
