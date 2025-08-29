From: "Gavin Kondrath" <78187175+gavink97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drafting-mono: init at 1.1-unstable-2024-06-04
Date: Fri, 29 Aug 2025 04:46:38 +0000
Message-ID: <438125.patch.978649eac28c@nixpkgs.nixlore.dev>
In-Reply-To: <438125@nixpkgs.nixlore.dev>
References: <438125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438125/commits/978649eac28cea845668c7fc06ee9d30a16fd012
X-GitHub-Login: gavink97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drafting-mono/package.nix | 33 +++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/dr/drafting-mono/package.nix

diff --git a/pkgs/by-name/dr/drafting-mono/package.nix b/pkgs/by-name/dr/drafting-mono/package.nix
new file mode 100644
index 000000000000..a08f50c5eb13
--- /dev/null
+++ b/pkgs/by-name/dr/drafting-mono/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+stdenvNoCC.mkDerivation {
+  pname = "drafting-mono";
+  version = "1.1-unstable-2024-06-04";
+
+  src = fetchFromGitHub {
+    owner = "indestructible-type";
+    repo = "Drafting";
+    rev = "c387df13576c3b541352725b021f9f99302e52d6";
+    hash = "sha256-J64mmDOzTV4MRuZO3MB2SSX5agCRjLDjXAPXuDfdlOM=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/fonts/truetype
+    cp fonts/*/*.otf $out/share/fonts/truetype
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://indestructibletype.com/Drafting/";
+    description = "Drafting* Mono a mixed serif typewriter inspired font by indestructible type*";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ gavink97 ];
+  };
+}
