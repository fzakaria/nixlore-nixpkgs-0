From: "Ori" <meow@ori.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] navidromePlugins.audiomuseai: init at 8
Date: Wed, 20 May 2026 12:04:05 +0000
Message-ID: <522214.patch.fe2e008b8812@nixpkgs.nixlore.dev>
In-Reply-To: <522214@nixpkgs.nixlore.dev>
References: <522214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522214/commits/fe2e008b8812c1bfa935b3ead94b2a6dee3b01b4
X-GitHub-Login: Valerie9686
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../navidrome/plugins/audiomuseai/package.nix | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/na/navidrome/plugins/audiomuseai/package.nix

diff --git a/pkgs/by-name/na/navidrome/plugins/audiomuseai/package.nix b/pkgs/by-name/na/navidrome/plugins/audiomuseai/package.nix
new file mode 100644
index 000000000000..31bf49bff008
--- /dev/null
+++ b/pkgs/by-name/na/navidrome/plugins/audiomuseai/package.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  pkgs,
+  buildNavidromePlugin,
+}:
+buildNavidromePlugin rec {
+  pname = "audiomuseai";
+  version = "8";
+
+  src = pkgs.fetchFromGitHub {
+    owner = "NeptuneHub";
+    repo = "AudioMuse-AI-NV-plugin";
+    tag = "v${version}";
+    hash = "sha256-WyobjyadD9IcY6mFYhCmuQgLbnoHpDoiLfINNfKmQM8=";
+  };
+
+  vendorHash = "sha256-mXes+doBSa5kcfHp1cuzTz30wnyyPN7NLC0iOSL8FDo=";
+
+  meta = {
+    description = "Navidrome plugin that integrates core AudioMuse-AI features into the Navidrome frontend.";
+    homepage = "https://github.com/NeptuneHub/AudioMuse-AI-NV-plugin";
+    license = lib.licenses.agpl3Only;
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+  };
+}
