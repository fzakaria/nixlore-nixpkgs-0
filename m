From: "nix-julia" <nix-julia2@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vazir-fonts: rename to vazirmatn and use installFonts hook
Date: Mon, 15 Jun 2026 13:18:21 +0000
Message-ID: <531957.patch.f40fc1dd1c9c@nixpkgs.nixlore.dev>
In-Reply-To: <531957@nixpkgs.nixlore.dev>
References: <531957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531957/commits/f40fc1dd1c9c1d7d25f281fcfeea26996a3ca073
X-GitHub-Login: nix-julia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vazir-fonts/package.nix | 35 ----------------------
 pkgs/by-name/va/vazirmatn/package.nix   | 40 +++++++++++++++++++++++++
 pkgs/top-level/aliases.nix              |  1 +
 3 files changed, 41 insertions(+), 35 deletions(-)
 delete mode 100644 pkgs/by-name/va/vazir-fonts/package.nix
 create mode 100644 pkgs/by-name/va/vazirmatn/package.nix

diff --git a/pkgs/by-name/va/vazir-fonts/package.nix b/pkgs/by-name/va/vazir-fonts/package.nix
deleted file mode 100644
index a5b32ddb5dd0..000000000000
--- a/pkgs/by-name/va/vazir-fonts/package.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchFromGitHub,
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "vazir-fonts";
-  version = "33.003";
-
-  src = fetchFromGitHub {
-    owner = "rastikerdar";
-    repo = "vazir-font";
-    rev = "v${version}";
-    hash = "sha256-C1UtfrRFzz0uv/hj8e7huXe4sNd5h7ozVhirWEAyXGg=";
-  };
-
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    find . -name '*.ttf' -exec install -m444 -Dt $out/share/fonts/truetype {} \;
-
-    runHook postInstall
-  '';
-
-  meta = {
-    homepage = "https://github.com/rastikerdar/vazir-font";
-    description = "Persian (Farsi) Font - قلم (فونت) فارسی وزیر";
-    license = lib.licenses.ofl;
-    platforms = lib.platforms.all;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/by-name/va/vazirmatn/package.nix b/pkgs/by-name/va/vazirmatn/package.nix
new file mode 100644
index 000000000000..cc8e45175041
--- /dev/null
+++ b/pkgs/by-name/va/vazirmatn/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  installFonts,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "vazirmatn";
+  version = "33.003";
+
+  src = fetchFromGitHub {
+    owner = "rastikerdar";
+    repo = "vazirmatn";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-C1UtfrRFzz0uv/hj8e7huXe4sNd5h7ozVhirWEAyXGg=";
+  };
+  __structuredAttrs = true;
+  strictDeps = true;
+  dontBuild = true;
+
+  outputs = [
+    "out"
+    "webfont"
+  ];
+  nativeBuildInputs = [ installFonts ];
+
+  installPhase = ''
+    runHook preInstall
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/rastikerdar/vazirmatn";
+    description = "Persian (Farsi) Font - قلم (فونت) فارسی وزیرمتن";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 244fbb2fdfa1..726877e4610a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2235,6 +2235,7 @@ mapAliases {
   varnish77 = throw "varnish 7.7 is EOL. Please upgrade to 'varnish80' or 'vinyl-cache_9'."; # Added 2026-05-01
   varnish77Packages = throw "varnish 7.7 is EOL. Please upgrade to 'varnish80' or 'vinyl-cache_9'."; # Added 2026-05-01
   vaultwarden-vault = throw "'vaultwarden-vault' has been renamed to/replaced by 'vaultwarden.webvault'"; # Converted to throw 2025-10-27
+  vazir-fonts = throw "'vazir-fonts' has been renamed to 'vazirmatn'"; # Added 2026-06-15
   vbetool = throw "'vbetool' has been removed as it is broken and not maintained upstream."; # Added 2025-06-11
   vboot_reference = vboot-utils; # Added 2025-11-01
   vc_0_7 = throw "'vc_0_7' has been removed as it was broken, unused in nixpkgs and unmaintained"; # Added 2025-10-20
