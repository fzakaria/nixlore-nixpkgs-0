From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sasview: fix build
Date: Sun, 06 Sep 2026 07:39:37 +0000
Message-ID: <560454.patch.598f813f53fe@nixpkgs.nixlore.dev>
In-Reply-To: <560454@nixpkgs.nixlore.dev>
References: <560454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560454/commits/598f813f53feb5c4cfab13912769bcf8ad5dbcec
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sasview/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/sa/sasview/package.nix b/pkgs/by-name/sa/sasview/package.nix
index 173bda74a259..3ec5bc79ea59 100644
--- a/pkgs/by-name/sa/sasview/package.nix
+++ b/pkgs/by-name/sa/sasview/package.nix
@@ -40,6 +40,11 @@ python3.pkgs.buildPythonApplication {
     hatch-vcs
   ];
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"src/sas/example_data/" = "sas/example_data"' ""
+  '';
+
   nativeBuildInputs = [
     qt6.wrapQtAppsHook
     pyside-tools-rcc
