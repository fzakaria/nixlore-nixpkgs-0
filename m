From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] zsa-udev-rules: unstable-2023-11-30 -> 0-unstable-2024-08-21
Date: Mon, 28 Sep 2026 17:01:51 +0000
Message-ID: <567944.patch.8b43731b3053@nixpkgs.nixlore.dev>
In-Reply-To: <567944@nixpkgs.nixlore.dev>
References: <567944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567944/commits/8b43731b30536ae9c437cdb7b006b801e978f51a
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsa-udev-rules/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zs/zsa-udev-rules/package.nix b/pkgs/by-name/zs/zsa-udev-rules/package.nix
index d1dd0ca9b1dd..45a1d7b88799 100644
--- a/pkgs/by-name/zs/zsa-udev-rules/package.nix
+++ b/pkgs/by-name/zs/zsa-udev-rules/package.nix
@@ -3,17 +3,18 @@
   stdenv,
   fetchFromGitHub,
   udevCheckHook,
+  unstableGitUpdater,
 }:
 
 stdenv.mkDerivation {
   pname = "zsa-udev-rules";
-  version = "unstable-2023-11-30";
+  version = "0-unstable-2024-08-21";
 
   src = fetchFromGitHub {
     owner = "zsa";
     repo = "wally";
-    rev = "a6648f6b543b703e3902faf5c08e997e0d58c909";
-    hash = "sha256-j9n3VoX+UngX12DF28rtNh+oy80Th1BINPQqk053lvE=";
+    rev = "dba608a2c08e66d41c5530444e9097eab5ede627";
+    hash = "sha256-a9KTJntFAkd7r66DDSPsukKqVEJGjPF14XLlRYHYY8s=";
   };
 
   nativeBuildInputs = [
@@ -33,6 +34,9 @@ stdenv.mkDerivation {
     cp dist/linux64/50-wally.rules $out/lib/udev/rules.d/
   '';
 
+  # The newest tag predates the current rules by two years.
+  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+
   meta = {
     description = "udev rules for ZSA devices";
     license = lib.licenses.mit;
