From: "Love Lysell Berglund" <love.lysell.berglund@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mpvScripts.mpv-sub-select: init at 0-unstable-2025-04-04
Date: Thu, 12 Feb 2026 02:22:47 +0000
Message-ID: <489622.patch.1c6710402ee8@nixpkgs.nixlore.dev>
In-Reply-To: <489622@nixpkgs.nixlore.dev>
References: <489622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489622/commits/1c6710402ee83a9e959c9d00bf1932e131761dd7
X-GitHub-Login: lovistovis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/mp/mpv/scripts/mpv-sub-select.nix | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/mp/mpv/scripts/mpv-sub-select.nix

diff --git a/pkgs/by-name/mp/mpv/scripts/mpv-sub-select.nix b/pkgs/by-name/mp/mpv/scripts/mpv-sub-select.nix
new file mode 100644
index 000000000000..9b7570e52c8d
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/mpv-sub-select.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildLua,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildLua (finalAttrs: {
+  pname = "mpv-sub-select";
+  version = "0-unstable-2025-04-04";
+
+  scriptPath = "sub-select.lua";
+  src = fetchFromGitHub {
+    owner = "CogentRedTester";
+    repo = "mpv-sub-select";
+    rev = "26d24a0fd1d69988eaedda6056a2c87d0a55b6cb";
+    hash = "sha256-+eVga4b7KIBnfrtmlgq/0HNjQVS3SK6YWVXCPvOeOOc=";
+  };
+
+  postPatch = ''
+    # changes default sub-select.json search location
+    substituteInPlace sub-select.lua \
+      --replace-fail '~~/script-opts' '${placeholder "out"}/share/mpv/script-opts'
+  '';
+
+  postInstall = ''
+    mkdir '${placeholder "out"}/share/mpv/script-opts'
+    cp sub-select.json '${placeholder "out"}/share/mpv/script-opts'
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "An advanced conditional subtitle track selector for mpv player";
+    homepage = "https://github.com/CogentRedTester/mpv-sub-select";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ lovistovis ];
+  };
+})
