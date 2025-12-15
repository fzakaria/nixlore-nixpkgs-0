From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pywal16: fix missing imagemagick dependency
Date: Mon, 15 Dec 2025 07:38:56 +0000
Message-ID: <470945.patch.6823b3173631@nixpkgs.nixlore.dev>
In-Reply-To: <470945@nixpkgs.nixlore.dev>
References: <470945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470945/commits/6823b3173631183967fb13de498a9d3e7952b1db
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: kylosus <jokersus.cava@gmail.com>
Co-authored-by: Aleksana <me@aleksana.moe>
---
 pkgs/by-name/py/pywal16/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/py/pywal16/package.nix b/pkgs/by-name/py/pywal16/package.nix
index dd1012e9f8eb..cfe36f447a51 100644
--- a/pkgs/by-name/py/pywal16/package.nix
+++ b/pkgs/by-name/py/pywal16/package.nix
@@ -28,6 +28,8 @@ python3.pkgs.buildPythonApplication rec {
     imagemagick
   ];
 
+  makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ imagemagick ]}" ];
+
   postInstall = ''
     installManPage data/man/man1/wal.1
   '';
