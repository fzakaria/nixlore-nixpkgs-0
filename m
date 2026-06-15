From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diffoscope: fix for apktool v3
Date: Mon, 15 Jun 2026 05:12:12 +0000
Message-ID: <531881.patch.9b575b0b628c@nixpkgs.nixlore.dev>
In-Reply-To: <531881@nixpkgs.nixlore.dev>
References: <531881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531881/commits/9b575b0b628c7479aa7980d7211013301a1d7b02
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diffoscope/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/di/diffoscope/package.nix b/pkgs/by-name/di/diffoscope/package.nix
index 20e30df4e5ea..cecc7280b7fc 100644
--- a/pkgs/by-name/di/diffoscope/package.nix
+++ b/pkgs/by-name/di/diffoscope/package.nix
@@ -128,7 +128,9 @@ python.pkgs.buildPythonApplication rec {
     substituteInPlace doc/Makefile --replace-fail "../bin" "$out/bin"
 
     substituteInPlace diffoscope/comparators/apk.py \
-      --replace-fail "from androguard.core.bytecodes import apk" "from androguard.core import apk"
+      --replace-fail "from androguard.core.bytecodes import apk" "from androguard.core import apk" \
+      --replace-fail "-k" "--keep-broken-res" \
+      --replace-fail "-m" "--match-original"
   '';
 
   nativeBuildInputs = [
