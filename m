From: "HackTFTP" <liamtftp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nix-easy-search: init at 1.0.0
Date: Thu, 27 Aug 2026 20:12:58 +0000
Message-ID: <557152.patch.47bf29275f97@nixpkgs.nixlore.dev>
In-Reply-To: <557152@nixpkgs.nixlore.dev>
References: <557152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557152/commits/47bf29275f9708bbba820e3e9aedabaffa11e056
X-GitHub-Login: Sh0rtRound-wq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-easy-search/package.nix | 35 +++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/ni/nix-easy-search/package.nix

diff --git a/pkgs/by-name/ni/nix-easy-search/package.nix b/pkgs/by-name/ni/nix-easy-search/package.nix
new file mode 100644
index 000000000000..94910b925107
--- /dev/null
+++ b/pkgs/by-name/ni/nix-easy-search/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "nix-easy-search";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "Sh0rtRound-wq";
+    repo = "NixEasySearch";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-LvWXZlTUVVJpcjKdVDojyuw246RgOm9dDh9LgWAT49I=";
+  };
+
+  vendorHash = null;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  postInstall = ''
+    mv $out/bin/nix-easy-search $out/bin/nes
+  '';
+
+  meta = {
+    description = "Fast NixOS package search CLI with clean output";
+    homepage = "https://github.com/Sh0rtRound-wq/NixEasySearch";
+    license = lib.licenses.mit;
+    mainProgram = "nes";
+    maintainers = [ lib.maintainers.sh0rtround ];
+    platforms = lib.platforms.unix;
+  };
+})
