From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mtools: install example config file
Date: Thu, 10 Dec 2026 17:25:34 +0000
Message-ID: <600431.patch.9d48e9b30ff9@nixpkgs.nixlore.dev>
In-Reply-To: <600431@nixpkgs.nixlore.dev>
References: <600431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600431/commits/9d48e9b30ff94fa46e7d7e30ed355ba725ff1f4a
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes the issue brought up in
https://github.com/NixOS/nixpkgs/pull/600061#pullrequestreview-6274604961

Some man pages reference $out/etc/mtools.conf which didn't exist before this.

i looked into the source code and concluded that the Makefile doesn't try
to install the example config file at any point, so i did it manually in
`postInstall`.
---
 pkgs/by-name/mt/mtools/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/mt/mtools/package.nix b/pkgs/by-name/mt/mtools/package.nix
index 083aa524c362..2e0b74081f19 100644
--- a/pkgs/by-name/mt/mtools/package.nix
+++ b/pkgs/by-name/mt/mtools/package.nix
@@ -32,6 +32,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  # install example config file
+  # mtools(1) and mtools(5) reference the file so it should exist
+  postInstall = ''
+    install -Dm444 mtools.conf -t $out/etc/
+  '';
+
   passthru = {
     updateScript = ./update.sh;
   };
