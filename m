From: "wetrustinprize" <me@wetrustinprize.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] audio-share: init at v0.3.4
Date: Sat, 04 Apr 2026 21:45:20 +0000
Message-ID: <506760.patch.314219a38ed4@nixpkgs.nixlore.dev>
In-Reply-To: <506760@nixpkgs.nixlore.dev>
References: <506760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506760/commits/314219a38ed4ca335ae176546e8865505ae03b98
X-GitHub-Login: wetrustinprize
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audio-share/package.nix | 36 +++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/au/audio-share/package.nix

diff --git a/pkgs/by-name/au/audio-share/package.nix b/pkgs/by-name/au/audio-share/package.nix
new file mode 100644
index 000000000000..e7bf4f4a925c
--- /dev/null
+++ b/pkgs/by-name/au/audio-share/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  pipewire,
+}:
+stdenv.mkDerivation rec {
+  pname = "audio-share";
+  version = "0.3.4";
+
+  src = fetchurl {
+    url = "https://github.com/mkckr0/audio-share/releases/download/v${version}/audio-share-server-cmd-linux.tar.gz";
+    hash = "sha256-3PJculwZ8L7YwS7Hw3RSHlx9mL5Q0M6YhiUWELtDUk8=";
+  };
+
+  nativeBuildInputs = [autoPatchelfHook];
+  buildInputs = [pipewire stdenv.cc.cc.lib];
+
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp bin/as-cmd $out/bin/as-cmd
+    chmod +x $out/bin/as-cmd
+  '';
+
+  meta = with lib; {
+    description = "Share Linux audio to an Android phone over the network";
+    homepage = "https://github.com/mkckr0/audio-share";
+    license = licenses.asl20;
+    maintainers = with maintainers; [wetrustinprize];
+    platforms = ["x86_64-linux"];
+    mainProgram = "as-cmd";
+  };
+}
