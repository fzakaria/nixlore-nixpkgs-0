From: "Abhishek Kumar" <abhi.kr.2100@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] icat: init at 0.5
Date: Tue, 18 Aug 2026 07:58:30 +0000
Message-ID: <553835.patch.56cda5d65ee8@nixpkgs.nixlore.dev>
In-Reply-To: <553835@nixpkgs.nixlore.dev>
References: <553835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553835/commits/56cda5d65ee851bd796f5fdf8a5d079203486623
X-GitHub-Login: abhi-kr-2100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/icat/package.nix | 43 ++++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/ic/icat/package.nix

diff --git a/pkgs/by-name/ic/icat/package.nix b/pkgs/by-name/ic/icat/package.nix
new file mode 100644
index 000000000000..ef7c5e8ba5da
--- /dev/null
+++ b/pkgs/by-name/ic/icat/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  imlib2,
+  libx11,
+}:
+
+stdenv.mkDerivation {
+  pname = "icat";
+  version = "0.5";
+
+  src = fetchFromGitHub {
+    owner = "atextor";
+    repo = "icat";
+    rev = "5d04cc2f14f81016b522865bc764f042db22ee81";
+    hash = "sha256-aiLPVdKSppT/PWPW0Ue475WG61pBLh8OtLuk2/UU3nM=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  buildInputs = [
+    imlib2
+    libx11
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    cp icat $out/bin
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Outputs images in 256-color capable terminals";
+    homepage = "https://github.com/atextor/icat";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ abhi-kr-2100 ];
+    mainProgram = "icat";
+    platforms = lib.platforms.linux;
+  };
+}
