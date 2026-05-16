From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] speedify: drop
Date: Sat, 16 May 2026 14:16:23 +0000
Message-ID: <520939.patch.328b4a7ecda6@nixpkgs.nixlore.dev>
In-Reply-To: <520939@nixpkgs.nixlore.dev>
References: <520939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520939/commits/328b4a7ecda69a487e755ee5f4217e8e26736cb6
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/speedify/package.nix | 61 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 61 deletions(-)
 delete mode 100644 pkgs/by-name/sp/speedify/package.nix

diff --git a/pkgs/by-name/sp/speedify/package.nix b/pkgs/by-name/sp/speedify/package.nix
deleted file mode 100644
index 9d83ca8c86fd..000000000000
--- a/pkgs/by-name/sp/speedify/package.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  stdenv,
-  dpkg,
-  fetchurl,
-  procps,
-  net-tools,
-  autoPatchelfHook,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "speedify";
-  version = "15.8.2-12611";
-
-  src = fetchurl {
-    url = "https://apt.connectify.me/pool/main/s/speedify/speedify_${finalAttrs.version}_amd64.deb";
-    hash = "sha256-61GQZkXBe3EQpOUODpL60SCHJO0FGqvpL9xFn+q+kPs=";
-  };
-
-  nativeBuildInputs = [
-    dpkg
-    autoPatchelfHook
-  ];
-
-  buildInputs = [
-    procps
-    net-tools
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    substituteInPlace "usr/share/speedify/SpeedifyStartup.sh" "usr/share/speedify/SpeedifyShutdown.sh" "usr/share/speedify/GenerateLogs.sh" \
-      --replace-fail '/usr/share/' "$out/share/"
-    substituteInPlace "usr/share/speedify/SpeedifyStartup.sh" \
-      --replace-fail 'logs' "/var/log/speedify"
-
-    mkdir -p $out/share/
-    mv usr/share $out/
-    mkdir -p $out/etc/
-    mv lib/systemd $out/etc/
-
-    mkdir -p $out/bin
-    ln -s $out/share/speedify/speedify_cli $out/bin/speedify_cli
-
-    runHook postInstall
-  '';
-
-  meta = {
-    homepage = "https://speedify.com/";
-    description = "Use multiple internet connections in parallel";
-    longDescription = ''
-      Combine multiple internet connections (Wi-Fi, 4G, 5G, Ethernet, Starlink, Satellite, and more)
-      to improve the stability, speed, and security of your online experiences.
-      Check corresponding option {option}`services.speedify.enable`
-    '';
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.unfree;
-    platforms = [ "x86_64-linux" ];
-    maintainers = with lib.maintainers; [ zahrun ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 403b2b4aa6ed..e22180aba2eb 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1959,6 +1959,7 @@ mapAliases {
   spark2014 = throw "'spark2014' has been renamed to/replaced by 'gnatprove'"; # Converted to throw 2025-10-27
   spectrojack = throw "'spectrojack' was remove due to lack of upstream maintenance and relying on gtk2"; # Added 2025-12-02
   speed_dreams = speed-dreams; # Added 2026-01-19
+  speedify = throw "'speedify' was remove due to beeing broken and unmaintained"; # Added 2026-05-16
   spidermonkey_91 = throw "'spidermonkey_91 is EOL since 2022/09"; # Added 2025-08-26
   spoof = throw "'spoof' has been removed, as it is broken with the latest MacOS versions and is unmaintained upstream"; # Added 2025-11-14
   spotify-unwrapped = throw "'spotify-unwrapped' has been renamed to/replaced by 'spotify'"; # Converted to throw 2025-10-27
