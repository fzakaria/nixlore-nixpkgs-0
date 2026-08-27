From: "Sh0rtRound" <97189175+Sh0rtRound-wq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nix-easy-search: init at 1.0.0
Date: Thu, 27 Aug 2026 19:55:36 +0000
Message-ID: <557146.patch.542f5e448dc9@nixpkgs.nixlore.dev>
In-Reply-To: <557146@nixpkgs.nixlore.dev>
References: <557146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557146/commits/542f5e448dc94687dfeb6e5a7adffd4b2bf0fc38
X-GitHub-Login: Sh0rtRound-wq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-easy-search/package.nix | 33 +++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ni/nix-easy-search/package.nix

diff --git a/pkgs/by-name/ni/nix-easy-search/package.nix b/pkgs/by-name/ni/nix-easy-search/package.nix
new file mode 100644
index 000000000000..91dedb8d0bf5
--- /dev/null
+++ b/pkgs/by-name/ni/nix-easy-search/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "nix-easy-search";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "Sh0rtRound-wq";
+    repo = "NixEasySearch";
+    rev = "v${version}";
+    hash = "sha256-LvWXZlTUVVJpcjKdVDojyuw246RgOm9dDh9LgWAT49I=";
+  };
+
+  vendorHash = null;
+
+  strictDeps = true;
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
+  };
+}
