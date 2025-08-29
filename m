From: "Gavin Kondrath" <78187175+gavink97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] besley: init at 4.0-unstable-2023-01-09
Date: Fri, 29 Aug 2025 02:22:59 +0000
Message-ID: <438094.patch.428098cb78ca@nixpkgs.nixlore.dev>
In-Reply-To: <438094@nixpkgs.nixlore.dev>
References: <438094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438094/commits/428098cb78ca643f477008105b2758d0a5c1c4b7
X-GitHub-Login: gavink97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/besley/package.nix | 33 ++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/be/besley/package.nix

diff --git a/pkgs/by-name/be/besley/package.nix b/pkgs/by-name/be/besley/package.nix
new file mode 100644
index 000000000000..c39300459713
--- /dev/null
+++ b/pkgs/by-name/be/besley/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+stdenvNoCC.mkDerivation {
+  pname = "besley";
+  version = "4.0-unstable-2023-01-09";
+
+  src = fetchFromGitHub {
+    owner = "indestructible-type";
+    repo = "Besley";
+    rev = "99d5b97fcb863c4a667571ac8f86f745c345d3ab";
+    hash = "sha256-N6QU3Pd6EnIrdbRtDT3mW5ny683DBWo0odADJBSdA2E=";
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
+    homepage = "https://indestructibletype.com/Besley.html";
+    description = "Besley an antique slab serif font by indestructible type*";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ gavink97 ];
+  };
+}
