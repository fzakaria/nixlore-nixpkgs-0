From: "LazyStability" <LazilyStable@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pass-checkup: drop
Date: Thu, 22 Oct 2026 20:46:10 +0000
Message-ID: <577530.patch.4310adbc120c@nixpkgs.nixlore.dev>
In-Reply-To: <577530@nixpkgs.nixlore.dev>
References: <577530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577530/commits/4310adbc120cbae85531209b97add83eace3bd3b
X-GitHub-Login: LazyStability
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pass/extensions/checkup.nix | 51 ---------------------
 pkgs/by-name/pa/pass/extensions/default.nix |  2 +-
 pkgs/by-name/pa/passage/package.nix         |  1 -
 3 files changed, 1 insertion(+), 53 deletions(-)
 delete mode 100644 pkgs/by-name/pa/pass/extensions/checkup.nix

diff --git a/pkgs/by-name/pa/pass/extensions/checkup.nix b/pkgs/by-name/pa/pass/extensions/checkup.nix
deleted file mode 100644
index 689525089b89..000000000000
--- a/pkgs/by-name/pa/pass/extensions/checkup.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  curl,
-  findutils,
-  gnugrep,
-  gnused,
-  shellcheck,
-}:
-
-let
-  pname = "pass-checkup";
-  version = "0.2.2";
-in
-stdenv.mkDerivation {
-  inherit pname version;
-
-  src = fetchFromGitHub {
-    owner = "etu";
-    repo = pname;
-    rev = version;
-    sha256 = "1p65yxr00k35g4bnagszp8i03pmhnrcmipgrdsawps2ba8faqp6r";
-  };
-
-  nativeBuildInputs = [ shellcheck ];
-
-  postPatch = ''
-    substituteInPlace checkup.bash \
-      --replace curl ${curl}/bin/curl \
-      --replace find ${findutils}/bin/find \
-      --replace grep ${gnugrep}/bin/grep \
-      --replace sed ${gnused}/bin/sed
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -D -m755 checkup.bash $out/lib/password-store/extensions/checkup.bash
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Pass extension to check against the Have I been pwned API to see if your passwords are publicly leaked or not";
-    homepage = "https://github.com/etu/pass-checkup";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ etu ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/by-name/pa/pass/extensions/default.nix b/pkgs/by-name/pa/pass/extensions/default.nix
index 63eb93a890fc..2e635a782254 100644
--- a/pkgs/by-name/pa/pass/extensions/default.nix
+++ b/pkgs/by-name/pa/pass/extensions/default.nix
@@ -6,7 +6,7 @@ in
 
 {
   pass-audit = callPackage ./audit { };
-  pass-checkup = callPackage ./checkup.nix { };
+  pass-checkup = throw "'pass-checkup' has been removed as it is archived upstream; use pass audit instead."; # Added 2026-10-19
   pass-import = callPackage ./import.nix { };
   pass-otp = callPackage ./otp.nix { };
   pass-tomb = callPackage ./tomb.nix { };
diff --git a/pkgs/by-name/pa/passage/package.nix b/pkgs/by-name/pa/passage/package.nix
index e12e50544994..feb6df4279be 100644
--- a/pkgs/by-name/pa/passage/package.nix
+++ b/pkgs/by-name/pa/passage/package.nix
@@ -23,7 +23,6 @@
 let
   extensionsNotSupportinPassage = [
     "pass-audit"
-    "pass-checkup"
     "pass-import"
     "pass-tomb"
     "pass-update"
