From: "Gavin Kondrath" <78187175+gavink97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cooper: init at 1.01-unstable-2025-05-25
Date: Fri, 29 Aug 2025 01:33:13 +0000
Message-ID: <438083.patch.3358263b3da9@nixpkgs.nixlore.dev>
In-Reply-To: <438083@nixpkgs.nixlore.dev>
References: <438083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438083/commits/3358263b3da9c118047d19ff23d39410319300f7
X-GitHub-Login: gavink97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cooper/package.nix | 33 ++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/co/cooper/package.nix

diff --git a/pkgs/by-name/co/cooper/package.nix b/pkgs/by-name/co/cooper/package.nix
new file mode 100644
index 000000000000..f608413168f7
--- /dev/null
+++ b/pkgs/by-name/co/cooper/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+stdenvNoCC.mkDerivation {
+  pname = "cooper";
+  version = "1.01-unstable-2025-05-25";
+
+  src = fetchFromGitHub {
+    owner = "indestructible-type";
+    repo = "Cooper";
+    rev = "062a60572254535634569ab23b993a5745bab4ac";
+    hash = "sha256-4WaRFvAn32IfeCCDszOsmDxFuKnnADOXj/vj8SZB2mU=";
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
+    homepage = "https://indestructibletype.com/Cooper/index.html";
+    description = "Cooper* a revival of the Cooper font family by indestructible type*";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ gavink97 ];
+  };
+}
