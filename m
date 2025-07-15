From: "vai" <vai.sriv@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mac-mpd-control: init at 1.1.0
Date: Tue, 15 Jul 2025 01:07:23 +0000
Message-ID: <425258.patch.74512a166b1a@nixpkgs.nixlore.dev>
In-Reply-To: <425258@nixpkgs.nixlore.dev>
References: <425258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425258/commits/74512a166b1a5eb3cb79eefd29a44c842e838491
X-GitHub-Login: vaisriv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mac-mpd-control/package.nix | 49 +++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/ma/mac-mpd-control/package.nix

diff --git a/pkgs/by-name/ma/mac-mpd-control/package.nix b/pkgs/by-name/ma/mac-mpd-control/package.nix
new file mode 100644
index 000000000000..833f53d7cbc8
--- /dev/null
+++ b/pkgs/by-name/ma/mac-mpd-control/package.nix
@@ -0,0 +1,49 @@
+{
+  # lib & utils
+  lib,
+  fetchFromGitHub,
+  cmake,
+  stdenv,
+  nix-update-script
+}:
+
+stdenv.mkDerivation rec {
+  pname = "mac-mpd-control";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "stengland";
+    repo = "mac-mpd-control";
+    # pinned rev for now, as tagged major version is very old
+    # tag = "v${version}";
+    rev = "4cf9f462d6a7800ff38aa79ee57e7c4011030667";
+    hash = "sha256-HMk3hU3eKhaWCDHJRJGNRR+YMhSwfTxNDy97Wk8fcF4=";
+  };
+
+  buildInputs = [ cmake ];
+
+  # buildPhase = ''
+  #   make all
+  # '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp bin/mpdcontrold $out/bin/mpdcontrold
+
+    mkdir -p $out/LaunchAgents
+    cp skel/at.fox21.mpdcontrold.plist $out/LaunchAgents/at.fox21.mpdcontrold.plist
+    substituteInPlace $out/LaunchAgents/at.fox21.mpdcontrold.plist \
+      --replace "/var/empty/local/bin/" "$out/bin/"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    platforms = [ "aarch64-darwin" "x86_64-darwin" ];
+    changelog = "https://github.com/theOehrly/timple/releases/tag/v${version}";
+    description = "Extended functionality for plotting timedelta-like values with Matplotlib";
+    homepage = "https://github.com/theOehrly/timple";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ vaisriv or "vai" ];
+  };
+}
