From: "Marin" <git@mar.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cliamp: init at 1.20.1
Date: Fri, 06 Mar 2026 19:37:44 +0000
Message-ID: <497321.patch.f5b809a0e94a@nixpkgs.nixlore.dev>
In-Reply-To: <497321@nixpkgs.nixlore.dev>
References: <497321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497321/commits/f5b809a0e94ac4d624625ca2820ca2c5b65162f0
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cliamp/package.nix | 57 ++++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/cl/cliamp/package.nix

diff --git a/pkgs/by-name/cl/cliamp/package.nix b/pkgs/by-name/cl/cliamp/package.nix
new file mode 100644
index 000000000000..db3432b6a44b
--- /dev/null
+++ b/pkgs/by-name/cl/cliamp/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  pkg-config,
+  makeWrapper,
+  alsa-lib,
+  libogg,
+  libvorbis,
+  ffmpeg,
+  flac,
+  yt-dlp,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "cliamp";
+  version = "1.20.1";
+
+  src = fetchFromGitHub {
+    owner = "bjarneo";
+    repo = "cliamp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jT9nc2oBsQxJfDgncdnf668IzkUsvXI2G8DZNGQcWr0=";
+  };
+
+  vendorHash = "sha256-UMDCpfSGfvJmI+sImaFzgZpLNaLMgEnmGCqERwPokHM=";
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+  ];
+
+  buildInputs = [
+    alsa-lib
+    libogg
+    libvorbis
+    flac
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/cliamp \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          ffmpeg
+          yt-dlp
+        ]
+      }
+  '';
+
+  meta = {
+    description = "Terminal Winamp - a retro terminal music player inspired by Winamp 2.x";
+    homepage = "https://github.com/bjarneo/cliamp";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ supermarin ];
+    mainProgram = "cliamp";
+  };
+})
