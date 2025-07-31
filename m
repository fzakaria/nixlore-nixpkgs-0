From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wrtag: init at 0.15.0
Date: Thu, 31 Jul 2025 01:20:18 +0000
Message-ID: <429725.patch.5407242cb19e@nixpkgs.nixlore.dev>
In-Reply-To: <429725@nixpkgs.nixlore.dev>
References: <429725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429725/commits/5407242cb19ef54c45a8a5d6fca54b2359c9d8fe
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wr/wrtag/package.nix | 40 +++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/wr/wrtag/package.nix

diff --git a/pkgs/by-name/wr/wrtag/package.nix b/pkgs/by-name/wr/wrtag/package.nix
new file mode 100644
index 000000000000..f28d5d7584b5
--- /dev/null
+++ b/pkgs/by-name/wr/wrtag/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  testers,
+}:
+buildGoModule (finalAttrs: {
+  pname = "wrtag";
+  version = "0.15.0";
+
+  src = fetchFromGitHub {
+    owner = "sentriz";
+    repo = "wrtag";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ev/dfj6WpBZzOaN1RXHcEmkd2pVLX92J/VhoMXYGPPw=";
+  };
+
+  vendorHash = "sha256-es6pfWw3NqKKV9jfsgQhEU6IbWeptqbP0yvum/BxOuI=";
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      command = "wrtag --version";
+    };
+  };
+
+  meta = {
+    description = "Fast automated music tagging and organization based on MusicBrainz";
+    longDescription = ''
+      wrtag is a music tagging and organisation tool similar to Beets and MusicBrainz Picard.
+      Written in go, it aims to be simpler, more composable and faster.
+    '';
+    homepage = "https://github.com/sentriz/wrtag";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "wrtag";
+    maintainers = with lib.maintainers; [ quantenzitrone ];
+  };
+})
