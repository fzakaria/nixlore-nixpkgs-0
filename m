From: =?utf-8?q?Fr=C3=A9d=C3=A9ric_Christ?= <dev@ntr.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/61] python3Packages.mautrix: fix build
Date: Wed, 25 Feb 2026 15:28:56 +0000
Message-ID: <494069.patch.f6c9cba6ba89@nixpkgs.nixlore.dev>
In-Reply-To: <494069@nixpkgs.nixlore.dev>
References: <494069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494069/commits/f6c9cba6ba89bd2d2f64c4a9e70e19b234784154
X-GitHub-Login: matthiasdotsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dependency base58 was missing.
---
 pkgs/development/python-modules/mautrix/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/mautrix/default.nix b/pkgs/development/python-modules/mautrix/default.nix
index 69caaedc1126..d90a1b89fbdc 100644
--- a/pkgs/development/python-modules/mautrix/default.nix
+++ b/pkgs/development/python-modules/mautrix/default.nix
@@ -8,6 +8,7 @@
   attrs,
   yarl,
   # optional deps
+  base58,
   python-magic,
   python-olm,
   unpaddedbase64,
@@ -46,6 +47,7 @@ buildPythonPackage rec {
   optional-dependencies = {
     detect_mimetype = [ python-magic ];
     encryption = [
+      base58
       python-olm
       unpaddedbase64
       pycryptodome
