From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] liborcus: explicitly specify boost location
Date: Thu, 17 Jul 2025 09:31:29 +0000
Message-ID: <426045.patch.eee7651441fd@nixpkgs.nixlore.dev>
In-Reply-To: <426045@nixpkgs.nixlore.dev>
References: <426045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426045/commits/eee7651441fd6215a6f9ba42b8953b06680a7d07
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liborcus/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/liborcus/package.nix b/pkgs/by-name/li/liborcus/package.nix
index d50b469fc91e..b62653b695e0 100644
--- a/pkgs/by-name/li/liborcus/package.nix
+++ b/pkgs/by-name/li/liborcus/package.nix
@@ -36,6 +36,10 @@ stdenv.mkDerivation rec {
     zlib
   ];
 
+  configureFlags = [
+    "--with-boost=${boost.dev}"
+  ];
+
   preCheck =
     ''
       patchShebangs test/python
