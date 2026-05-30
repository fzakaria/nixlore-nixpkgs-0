From: "Julien Girard-Satabin" <julien.girard2@cea.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mariannefont: add at 0-unstable-2021-12-05
Date: Sat, 30 May 2026 16:01:29 +0000
Message-ID: <526013.patch.45e23b018714@nixpkgs.nixlore.dev>
In-Reply-To: <526013@nixpkgs.nixlore.dev>
References: <526013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526013/commits/45e23b0187147faf2a5ef04dcf4ae907c2bff879
X-GitHub-Login: GirardR1006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mariannefont/package.nix | 35 ++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/ma/mariannefont/package.nix

diff --git a/pkgs/by-name/ma/mariannefont/package.nix b/pkgs/by-name/ma/mariannefont/package.nix
new file mode 100644
index 000000000000..0caa8b6b4ad7
--- /dev/null
+++ b/pkgs/by-name/ma/mariannefont/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  installFonts,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "mariannefont";
+  version = "0-unstable-2021-12-05";
+
+  src = fetchFromGitHub {
+    owner = "JohannCOSTE";
+    repo = "marianne_ttf_tcpdf";
+    rev = "ee4d5025cd37b03562a0f2fb333b081fe7196dc5";
+    hash = "sha256-outIIWJtUWZW527i9ciP0AT5LGaQDO6IK9Kn6R8w6ZU=";
+  };
+
+  nativeBuildInputs = [ installFonts ];
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  meta = {
+    homepage = "https://www.info.gouv.fr/marque-de-letat/la-typographie";
+    description = "Font to be used in official French State
+    communication";
+    # Seems the official website forbid the use of the font for non-State
+    # communication, but the official decree
+    # https://www.legifrance.gouv.fr/circulaire/id/44935 is not that clear
+    # on that matter
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ GirardR1006 ];
+    platforms = lib.platforms.all;
+  };
+})
