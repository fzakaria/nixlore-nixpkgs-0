From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 95/98] python3Packages.imap-tools: skip tests broken on Python 3.14.7
Date: Thu, 13 Aug 2026 05:42:20 +0000
Message-ID: <552126.patch.771e482536d0@nixpkgs.nixlore.dev>
In-Reply-To: <552126@nixpkgs.nixlore.dev>
References: <552126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552126/commits/771e482536d0d1304246e43af17d749eaafa818a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3553fcac38b3a9e6cf8f85af4cb9294fdd5a1636)
Same with 3.13.15 as well, apparently:
https://hydra.nixos.org/build/342085659/step/3/log/tail
---
 pkgs/development/python-modules/imap-tools/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/imap-tools/default.nix b/pkgs/development/python-modules/imap-tools/default.nix
index 0fee24247912..fb65d3249eaa 100644
--- a/pkgs/development/python-modules/imap-tools/default.nix
+++ b/pkgs/development/python-modules/imap-tools/default.nix
@@ -30,6 +30,10 @@ buildPythonPackage rec {
     "test_folders"
     "test_idle"
     "test_live"
+    # broken on Python 3.14.7
+    # reported upstream: https://github.com/ikvk/imap_tools/issues/271
+    "test_login_quotes_plain_username"
+    "test_login_quotes_username_with_special_chars"
   ];
 
   pythonImportsCheck = [ "imap_tools" ];
