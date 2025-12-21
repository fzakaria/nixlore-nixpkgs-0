From: "r4v3n6101" <raven6107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] torrserver: init at 141
Date: Sun, 21 Dec 2025 15:57:19 +0000
Message-ID: <472989.patch.b1bb741aead4@nixpkgs.nixlore.dev>
In-Reply-To: <472989@nixpkgs.nixlore.dev>
References: <472989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472989/commits/b1bb741aead47bc4dfb935cd9e1068e062520d5d
X-GitHub-Login: r4v3n6101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/torrserver/package.nix | 42 ++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/to/torrserver/package.nix

diff --git a/pkgs/by-name/to/torrserver/package.nix b/pkgs/by-name/to/torrserver/package.nix
new file mode 100644
index 000000000000..20d4d6c45daa
--- /dev/null
+++ b/pkgs/by-name/to/torrserver/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGo126Module,
+  makeWrapper,
+  ffmpeg,
+}:
+buildGo126Module rec {
+  pname = "torrserver";
+  version = "141";
+
+  src = fetchFromGitHub {
+    owner = "YouROK";
+    repo = "TorrServer";
+    tag = "MatriX.${version}";
+    sha256 = "sha256-OeAAYyxfZxcx0ANeRAWJTrZMNWtdrM/pwXyO5QNTwYo=";
+  };
+  vendorHash = "sha256-rjdE9yf6S3ZovEeRO0+5sJsy9PRdFFejFDhkgJLMz58=";
+
+  modRoot = "server";
+  subPackages = [ "cmd" ];
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postInstall = ''
+    mv $out/bin/cmd $out/bin/torrserver
+
+    wrapProgram $out/bin/torrserver \
+      --set PATH ${lib.makeBinPath [ ffmpeg ]}
+  '';
+
+  meta = {
+    description = "Simple and powerful tool for streaming torrents";
+    homepage = "https://github.com/YouROK/TorrServer";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ r4v3n6101 ];
+  };
+}
