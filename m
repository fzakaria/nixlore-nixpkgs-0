From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mpv: restrict checks to Linux
Date: Sun, 29 Nov 2026 17:23:12 +0000
Message-ID: <595140.patch.83c6dfd7f7f7@nixpkgs.nixlore.dev>
In-Reply-To: <595140@nixpkgs.nixlore.dev>
References: <595140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595140/commits/83c6dfd7f7f7f6a01eb9f6a4d1034e04c7b2c147
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mpv/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/mpv/default.nix b/pkgs/development/python-modules/mpv/default.nix
index e914fb4c02da..517b394b87ff 100644
--- a/pkgs/development/python-modules/mpv/default.nix
+++ b/pkgs/development/python-modules/mpv/default.nix
@@ -33,6 +33,10 @@ buildPythonPackage rec {
 
   buildInputs = [ mpv ];
 
+  # Most tests require Xvfb (only available on Linux); the remaining non-Xvfb tests
+  # call mpv_initialize(), which aborts in TouchBar / NSCoreUIImageRep on Darwin
+  doCheck = stdenv.hostPlatform.isLinux;
+
   nativeCheckInputs = [
     pytestCheckHook
     pyvirtualdisplay
