From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] y-cruncher: init at 0.8.6.9545
Date: Thu, 07 Aug 2025 16:56:38 +0000
Message-ID: <431795.patch.94a8de68cc8c@nixpkgs.nixlore.dev>
In-Reply-To: <431795@nixpkgs.nixlore.dev>
References: <431795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431795/commits/94a8de68cc8cd86c0f71e16d124f89cbc70f228b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: savalet <me@savalet.dev>
---
 pkgs/by-name/y-/y-cruncher/package.nix | 73 ++++++++++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/y-/y-cruncher/package.nix

diff --git a/pkgs/by-name/y-/y-cruncher/package.nix b/pkgs/by-name/y-/y-cruncher/package.nix
new file mode 100644
index 000000000000..d5b90c162be0
--- /dev/null
+++ b/pkgs/by-name/y-/y-cruncher/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  makeBinaryWrapper,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "y-cruncher";
+  version = "0.8.6.9545";
+
+  src = fetchurl {
+    url = "https://github.com/Mysticial/y-cruncher/releases/download/v${finalAttrs.version}/y-cruncher.v${finalAttrs.version}-static.tar.xz";
+    hash = "sha256-R57uTP45CXGi3+dcH0eyxR2ewjZKNxIyGHyh6mh7FUk=";
+  };
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 y-cruncher -t $out/lib/y-cruncher/
+    install -Dm755 Binaries/*~* -t $out/lib/y-cruncher/Binaries/
+    install -Dm644 Binaries/Digits/*.txt -t $out/lib/y-cruncher/Binaries/Digits/
+    install -Dm644 Custom\ Formulas/*.cfg -t $out/lib/y-cruncher/Custom\ Formulas/
+    makeWrapper $out/lib/y-cruncher/y-cruncher $out/bin/y-cruncher
+
+    install -Dm644 "Command Lines.txt" -t $out/share/doc/y-cruncher/
+    install -Dm644 "Read Me.txt" -t $out/share/doc/y-cruncher/
+    install -Dm644 "Username.txt" -t $out/share/doc/y-cruncher/
+    install -Dm644 Binaries/*.txt -t $out/share/doc/y-cruncher/
+    install -Dm644 Custom\ Formulas/#README.txt -t $out/share/doc/y-cruncher/
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Compute Pi and other constants to billions of digits";
+    longDescription = ''
+      How fast can your computer compute Pi?
+
+      y-cruncher is a program that can compute Pi and other constants
+      to trillions of digits.
+
+      It is the first of its kind that is multi-threaded and scalable
+      to multi-core systems. Ever since its launch in 2009, it has
+      become a common benchmarking and stress-testing application for
+      overclockers and hardware enthusiasts.
+
+      y-cruncher has been used to set several world records for the
+      most digits of Pi ever computed.
+    '';
+    homepage = "https://www.numberworld.org/y-cruncher/";
+    downloadPage = "https://www.numberworld.org/y-cruncher/#Download";
+    changelog = "https://www.numberworld.org/y-cruncher/version_history.html";
+    license = with lib.licenses; [
+      unfree
+      asl20 # Apache Commons + HTTP Client
+      bsd3 # Intel Cilk Run-Time Library
+    ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = with lib.maintainers; [ normalcea ];
+    mainProgram = "y-cruncher";
+    platforms = [ "x86_64-linux" ];
+  };
+})
