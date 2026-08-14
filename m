From: "YTG123" <ytg1234@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] culmus-fancy: init at 0.0.20240129.1
Date: Fri, 14 Aug 2026 11:12:51 +0000
Message-ID: <552619.patch.eb2178d26027@nixpkgs.nixlore.dev>
In-Reply-To: <552619@nixpkgs.nixlore.dev>
References: <552619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552619/commits/eb2178d26027270bae2cdb882b4143833caeca68
X-GitHub-Login: YTG1234
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream doesn't provide versioned links so we rely on Debian; see PR
for more info.

culmus-fancy: comply with nixpkgs-vet

Add `strictDeps' and `__structuredAttrs'.

culmus-fancy: use finalAttrs instead of rec

culmus-fancy: use installFonts hook

culmus-fancy: Apply suggestion of @SuperSandro2000
---
 pkgs/by-name/cu/culmus-fancy/package.nix | 37 ++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/cu/culmus-fancy/package.nix

diff --git a/pkgs/by-name/cu/culmus-fancy/package.nix b/pkgs/by-name/cu/culmus-fancy/package.nix
new file mode 100644
index 000000000000..6f46b4f6cd0e
--- /dev/null
+++ b/pkgs/by-name/cu/culmus-fancy/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitLab,
+  installFonts,
+  gitUpdater,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "culmus-fancy";
+  version = "0.0.20240129.1";
+
+  src = fetchFromGitLab {
+    domain = "salsa.debian.org";
+    owner = "hebrew-team";
+    repo = "culmus-fancy";
+    tag = "debian/${finalAttrs.version}";
+    hash = "sha256-ZefHhr1rwCVdLbmvQI305w2k2kDxJURD0KUG8mmEwoc=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ installFonts ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "debian/"; };
+
+  meta = {
+    homepage = "https://culmus.sourceforge.io/index.html";
+    description = "Additional Fonts from the Culmus Project";
+    longDescription = "The Fancy Fonts and Taamey Culmus are maintained independently and not included in the standard Culmus distribution.";
+    platforms = lib.platforms.all;
+    license = lib.licenses.gpl2;
+    sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
+    maintainers = [ lib.maintainers.ytg123 ];
+  };
+})
