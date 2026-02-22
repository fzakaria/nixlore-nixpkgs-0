From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] warpd: drop
Date: Sun, 22 Feb 2026 20:14:42 +0000
Message-ID: <493120.patch.cb55a40cc154@nixpkgs.nixlore.dev>
In-Reply-To: <493120@nixpkgs.nixlore.dev>
References: <493120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493120/commits/cb55a40cc154ff00e93ce9d09ba2f64477960a4d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/warpd/package.nix | 73 -------------------------------
 pkgs/top-level/aliases.nix        |  1 +
 2 files changed, 1 insertion(+), 73 deletions(-)
 delete mode 100644 pkgs/by-name/wa/warpd/package.nix

diff --git a/pkgs/by-name/wa/warpd/package.nix b/pkgs/by-name/wa/warpd/package.nix
deleted file mode 100644
index 2fff926f9ce7..000000000000
--- a/pkgs/by-name/wa/warpd/package.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  git,
-  withWayland ? true,
-  cairo,
-  libxkbcommon,
-  wayland,
-  withX ? true,
-  libxi,
-  libxinerama,
-  libxft,
-  libxfixes,
-  libxtst,
-  libx11,
-  libxext,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "warpd";
-  version = "1.3.5";
-
-  src = fetchFromGitHub {
-    owner = "rvaiya";
-    repo = "warpd";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-5B3Ec+R1vF2iI0ennYcsRlnFXJkSns0jVbyAWJA4lTU=";
-    leaveDotGit = true;
-  };
-
-  nativeBuildInputs = [ git ];
-
-  buildInputs =
-    lib.optionals withWayland [
-      cairo
-      libxkbcommon
-      wayland
-    ]
-    ++ lib.optionals withX [
-      libxi
-      libxinerama
-      libxft
-      libxfixes
-      libxtst
-      libx11
-      libxext
-    ];
-
-  makeFlags = [
-    "PREFIX=$(out)"
-  ]
-  ++ lib.optional (!withWayland) "DISABLE_WAYLAND=y"
-  ++ lib.optional (!withX) "DISABLE_X=y";
-
-  postPatch = ''
-    substituteInPlace mk/linux.mk \
-      --replace '-m644' '-Dm644' \
-      --replace '-m755' '-Dm755' \
-      --replace 'warpd.1.gz $(DESTDIR)' 'warpd.1.gz -t $(DESTDIR)' \
-      --replace 'bin/warpd $(DESTDIR)' 'bin/warpd -t $(DESTDIR)'
-  '';
-
-  meta = {
-    description = "Modal keyboard driven interface for mouse manipulation";
-    homepage = "https://github.com/rvaiya/warpd";
-    changelog = "https://github.com/rvaiya/warpd/blob/${finalAttrs.src.rev}/CHANGELOG.md";
-    maintainers = with lib.maintainers; [ hhydraa ];
-    license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
-    mainProgram = "warpd";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a140fabc2217..824989de3825 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2757,6 +2757,7 @@ mapAliases {
   wapp = throw "'wapp' has been renamed to/replaced by 'tclPackages.wapp'"; # Converted to throw 2025-10-27
   warmux = throw "'warmux' has been removed as it is unmaintained and broken"; # Added 2025-11-03
   warp-plus = throw "'warp-plus' has been removed as it is unmaintained and broken"; # Added 2026-07-05
+  warpd = throw "'warpd' has been removed as it is unmaintained upstream"; # Added 2026-10-13
   warsow = throw "'warsow' has been removed as it is unmaintained and is broken"; # Added 2025-10-09
   warsow-engine = throw "'warsow-engine' has been removed as it is unmaintained and is broken"; # Added 2025-10-09
   wasistlos = throw "'wasistlos' has been removed because it was unmaintained and archived upstream. Consider using 'karere' instead"; # Added 2026-04-13
