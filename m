From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] usync: drop
Date: Thu, 18 Dec 2025 10:43:45 +0000
Message-ID: <471970.patch.52130821e6a8@nixpkgs.nixlore.dev>
In-Reply-To: <471970@nixpkgs.nixlore.dev>
References: <471970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471970/commits/52130821e6a898957b1cb23b17876347ad87fa12
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/usync/package.nix | 40 -------------------------------
 pkgs/top-level/aliases.nix        |  1 +
 2 files changed, 1 insertion(+), 40 deletions(-)
 delete mode 100644 pkgs/by-name/us/usync/package.nix

diff --git a/pkgs/by-name/us/usync/package.nix b/pkgs/by-name/us/usync/package.nix
deleted file mode 100644
index 64cddf861a1b..000000000000
--- a/pkgs/by-name/us/usync/package.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  scsh,
-  rsync,
-  unison,
-}:
-
-stdenv.mkDerivation {
-  pname = "usync";
-  version = "0.0.3";
-
-  src = fetchFromGitHub {
-    owner = "ebzzry";
-    repo = "usync";
-    rev = "99f11b0c196a81843f55ca3456abcb85149b6d51";
-    sha256 = "16i1q8f0jmfd43rb8d70l2b383vr5ib4kh7iq3yd345q7xjz9c2j";
-  };
-
-  installPhase = ''
-    install -m 555 -Dt $out/bin $pname
-  '';
-
-  postFixup = ''
-    substituteInPlace $out/bin/$pname --replace "/usr/bin/env scsh" "${scsh}/bin/scsh"
-    substituteInPlace $out/bin/$pname --replace "(rsync " "(${rsync}/bin/rsync "
-    substituteInPlace $out/bin/$pname --replace "(unison " "(${unison}/bin/unison "
-  '';
-
-  meta = {
-    homepage = "https://github.com/ebzzry/usync";
-    description = "Simple site-to-site synchronization tool";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.unix;
-    mainProgram = "usync";
-  };
-
-  dontBuild = true;
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1629f037c09d..d03a80ed8074 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1657,6 +1657,7 @@ mapAliases {
   unicap = throw "'unicap' has been removed because it is unmaintained"; # Added 2025-05-17
   unifi-poller = throw "'unifi-poller' has been renamed to/replaced by 'unpoller'"; # Converted to throw 2025-10-27
   unzoo = throw "'unzoo' has been removed since it is unmaintained upstream and doesn't compile with newer versions of GCC anymore"; # Removed 2025-05-24
+  usync = throw "'usync' has been removed as it is unused and unmaintained upstream"; # Added 2025-12-18
   util-linuxCurses = throw "'util-linuxCurses' has been renamed to/replaced by 'util-linux'"; # Converted to throw 2025-10-27
   utillinux = warnAlias "'utillinux' has been renamed to/replaced by 'util-linux'" util-linux; # Converted to warning 2025-10-28
   vaapiIntel = throw "'vaapiIntel' has been renamed to/replaced by 'intel-vaapi-driver'"; # Converted to throw 2025-10-27
