From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tlclient: 4.18.0-3768 -> 4.19.0-4005
Date: Sat, 06 Sep 2025 02:59:48 +0000
Message-ID: <440575.patch.a9e32206f9ea@nixpkgs.nixlore.dev>
In-Reply-To: <440575@nixpkgs.nixlore.dev>
References: <440575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440575/commits/a9e32206f9ea804bd26ba134253416996c17afa8
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tlclient/package.nix | 109 +++++++++++++--------------
 1 file changed, 51 insertions(+), 58 deletions(-)

diff --git a/pkgs/by-name/tl/tlclient/package.nix b/pkgs/by-name/tl/tlclient/package.nix
index 36bfa0d2e956..d9cc733310ca 100644
--- a/pkgs/by-name/tl/tlclient/package.nix
+++ b/pkgs/by-name/tl/tlclient/package.nix
@@ -9,71 +9,64 @@
   testers,
 }:
 
-stdenv.mkDerivation (
-  finalAttrs:
-  let
-    version = "4.18.0";
-    buildNum = "3768";
-  in
-  {
-    pname = "tlclient";
-    version = "${version}-${buildNum}";
+let
+  version = "4.19.0";
+  buildNum = "4005";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tlclient";
+  version = "${version}-${buildNum}";
 
-    src = fetchurl {
-      url = "https://www.cendio.com/downloads/clients/tl-${finalAttrs.version}-client-linux-dynamic-x86_64.tar.gz";
-      hash = "sha256-fTezGhn0UESEQRPrHYVZNcplV48wb5X/xqplIfLRLAA=";
-    };
-
-    nativeBuildInputs = [
-      autoPatchelfHook
-    ];
+  src = fetchurl {
+    url = "https://www.cendio.com/downloads/clients/tl-${finalAttrs.version}-client-linux-dynamic-x86_64.tar.gz";
+    hash = "sha256-shlhu0m+TPgw3ndR70QdJ6Z0AyJdI/xmHJv+ZbFVokE=";
+  };
 
-    buildInputs = [
-      alsa-lib
-      libX11
-      pcsclite
-    ];
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
 
-    dontConfigure = true;
-    dontBuild = true;
+  buildInputs = [
+    alsa-lib
+    libX11
+    pcsclite
+  ];
 
-    installPhase = ''
-      runHook preInstall
+  dontConfigure = true;
+  dontBuild = true;
 
-      mkdir -p "$out"
-      cp -R lib "$out/"
-      cp -R lib/tlclient/share "$out/"
+  installPhase = ''
+    runHook preInstall
 
-      install -Dm644 "lib/tlclient/EULA.txt" "$out/share/licenses/tlclient/EULA.txt"
-      install -m644 "lib/tlclient/open_source_licenses.txt" "$out/share/licenses/tlclient/open_source_licenses.txt"
-      substituteInPlace "$out/share/applications/thinlinc-client.desktop" \
-        --replace-fail "/opt/thinlinc/bin/" ""
+    rm etc/ssh_known_hosts
+    rm --recursive lib/tlclient/lib
+    substituteInPlace lib/tlclient/share/applications/thinlinc-client.desktop \
+      --replace-fail "/opt/thinlinc/bin/" ""
+    cp --recursive . $out
+    cp --recursive $out/lib/tlclient/share $out/share
+    install -D --mode=0644 $out/lib/tlclient/EULA.txt $out/share/licenses/tlclient/EULA.txt
+    install -D --mode=0644 $out/lib/tlclient/open_source_licenses.txt $out/share/licenses/tlclient/open_source_licenses.txt
 
-      install -Dm644 "etc/tlclient.conf" "$out/etc/tlclient.conf"
-      install -Dm755 bin/tlclient* -t "$out/bin"
-      install -Dm644 "lib/tlclient/thinlinc_128.png" "$out/share/icons/hicolor/128x128/apps/thinlinc-client.png"
+    runHook postInstall
+  '';
 
-      runHook postInstall
-    '';
-
-    passthru.tests.version = testers.testVersion {
-      package = finalAttrs.finalPackage;
-      version = "${version} build ${buildNum}";
-    };
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+    version = "${version} build ${buildNum}";
+  };
 
-    meta = {
-      description = "Linux remote desktop client built on open source technology";
-      license = {
-        fullName = "Cendio End User License Agreement 3.2";
-        url = "https://www.cendio.com/thinlinc/docs/legal/eula";
-        free = false;
-      };
-      homepage = "https://www.cendio.com/";
-      changelog = "https://www.cendio.com/thinlinc/docs/relnotes/${version}/";
-      maintainers = with lib.maintainers; [ felixalbrigtsen ];
-      platforms = with lib.platforms; linux ++ darwin ++ windows;
-      broken = !(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64);
-      mainProgram = "tlclient";
+  meta = {
+    description = "Linux remote desktop client built on open source technology";
+    license = {
+      fullName = "Cendio end-user license agreement";
+      url = "https://www.cendio.com/thinlinc/docs/legal/eula";
+      free = false;
     };
-  }
-)
+    homepage = "https://www.cendio.com/";
+    changelog = "https://www.cendio.com/thinlinc/docs/relnotes/${version}/";
+    maintainers = with lib.maintainers; [ felixalbrigtsen ];
+    platforms = with lib.platforms; linux ++ darwin ++ windows;
+    broken = !(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64);
+    mainProgram = "tlclient";
+  };
+})
