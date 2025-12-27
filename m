From: "Samir Talwar" <samir@functional.computer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] airconnect: init at 1.12.2
Date: Sat, 27 Dec 2025 21:35:29 +0000
Message-ID: <474636.patch.ba22d101a12e@nixpkgs.nixlore.dev>
In-Reply-To: <474636@nixpkgs.nixlore.dev>
References: <474636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474636/commits/ba22d101a12e628eb5263e5a5587b6c5e47744b2
X-GitHub-Login: SamirTalwar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AirConnect sends audio to UPnP/Sonos/Chromecast players using AirPlay.
---
 pkgs/by-name/ai/airconnect/package.nix | 83 ++++++++++++++++++++++++++
 1 file changed, 83 insertions(+)
 create mode 100644 pkgs/by-name/ai/airconnect/package.nix

diff --git a/pkgs/by-name/ai/airconnect/package.nix b/pkgs/by-name/ai/airconnect/package.nix
new file mode 100644
index 000000000000..a884c2933139
--- /dev/null
+++ b/pkgs/by-name/ai/airconnect/package.nix
@@ -0,0 +1,83 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  openssl,
+}:
+let
+  # https://github.com/philippe44/cross-compiling/blob/master/README.md
+  #
+  # The author has their own way of managing cross-compilation.
+  # We hook into their `make` process with the correct "host" and "platform" to
+  # build the appropriate binaries.
+  #
+  # Supported targets are specified in:
+  #   https://github.com/philippe44/AirConnect/blob/master/build.sh
+  host =
+    if stdenv.hostPlatform.isLinux then
+      "linux"
+    else if stdenv.hostPlatform.isDarwin then
+      "macos"
+    else
+      throw "Unsupported operating system.";
+  platform =
+    if stdenv.hostPlatform.isLinux then
+      stdenv.targetPlatform.linuxArch
+    else if stdenv.hostPlatform.isDarwin then
+      stdenv.targetPlatform.darwinArch
+    else
+      throw "Unsupported architecture.";
+in
+stdenv.mkDerivation rec {
+  pname = "airconnect";
+  version = "1.12.2";
+
+  src = fetchFromGitHub {
+    owner = "philippe44";
+    repo = "AirConnect";
+    rev = version;
+    hash = "sha256-+oxRL+6qzEjN9uL/AM9hI/IvFjRk7qUGt3m4m/TlNRA=";
+    fetchSubmodules = true; # many dependencies pulled in through Git, most written by the same author
+  };
+
+  buildInputs = [
+    openssl
+  ];
+
+  env = {
+    # required by the `make` targets
+    PLATFORM = platform;
+    HOST = host;
+    # explicitly link in OpenSSL, as it's required but assumed
+    NIX_LDFLAGS = "-lcrypto -lssl";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+    make -C aircast directory ../bin/aircast-${host}-${platform}
+    make -C airupnp directory ../bin/airupnp-${host}-${platform}
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -D bin/aircast-${host}-${platform} $out/bin/aircast
+    install -D bin/airupnp-${host}-${platform} $out/bin/airupnp
+    runHook postInstall
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Send audio to UPnP/Sonos/Chromecast players using AirPlay";
+    homepage = "https://github.com/philippe44/AirConnect";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ SamirTalwar ];
+    platforms = lib.platforms.linux;
+    # This should work on Darwin, but does not link correctly against OpenSSL
+    # Details: https://github.com/philippe44/AirConnect/discussions/511
+    badPlatforms = lib.platforms.darwin;
+    changelog = "https://github.com/philippe44/AirConnect/blob/master/CHANGELOG";
+  };
+}
