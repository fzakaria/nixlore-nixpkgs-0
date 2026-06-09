From: "Lan Tian" <xuyh0120@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dump978: init at 11.0
Date: Tue, 09 Jun 2026 06:12:17 +0000
Message-ID: <529778.patch.f0a5de5d2018@nixpkgs.nixlore.dev>
In-Reply-To: <529778@nixpkgs.nixlore.dev>
References: <529778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529778/commits/f0a5de5d201833948a3ab385dcba077f418f8cdf
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dump978/package.nix | 43 +++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/du/dump978/package.nix

diff --git a/pkgs/by-name/du/dump978/package.nix b/pkgs/by-name/du/dump978/package.nix
new file mode 100644
index 000000000000..0803d979dde8
--- /dev/null
+++ b/pkgs/by-name/du/dump978/package.nix
@@ -0,0 +1,43 @@
+{
+  fetchFromGitHub,
+  lib,
+  stdenv,
+  boost186,
+  soapysdr-with-plugins,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dump978";
+  version = "11.0";
+  src = fetchFromGitHub {
+    owner = "flightaware";
+    repo = "dump978";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-phXdZNin0wuV8lSOUIgQ1IvtqH+WClD2ApuI8nftQUo=";
+  };
+
+  enableParallelBuilding = true;
+
+  buildInputs = [
+    boost186
+    soapysdr-with-plugins
+  ];
+
+  makeFlags = [ "VERSION=${finalAttrs.version}" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp -v dump978-fa skyaware978 $out/bin
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "FlightAware's 978MHz UAT demodulator";
+    homepage = "https://github.com/flightaware/dump978";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ xddxdd ];
+    mainProgram = "dump978-fa";
+  };
+})
