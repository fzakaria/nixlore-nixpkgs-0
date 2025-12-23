From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] python3.pkgs.qtile: put pkg-config in nativeBuildInputs
Date: Tue, 23 Dec 2025 13:09:14 +0000
Message-ID: <473576.patch.93893f783ef5@nixpkgs.nixlore.dev>
In-Reply-To: <473576@nixpkgs.nixlore.dev>
References: <473576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473576/commits/93893f783ef58257a7468a6275f130e9d5a8d3fc
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is not part of the Python build system, but rather an executable
needed during the build. See:
https://github.com/NixOS/nixpkgs/blob/nixos-25.05/doc/languages-frameworks/python.section.md?plain=1#L215-L216
---
 pkgs/development/python-modules/qtile/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/qtile/default.nix b/pkgs/development/python-modules/qtile/default.nix
index 580a94a25829..e303bd4e0514 100644
--- a/pkgs/development/python-modules/qtile/default.nix
+++ b/pkgs/development/python-modules/qtile/default.nix
@@ -50,6 +50,8 @@ buildPythonPackage rec {
   build-system = [
     setuptools
     setuptools-scm
+  ];
+  nativeBuildInputs = [
     pkg-config
   ];
 
