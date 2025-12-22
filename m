From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] pywal16: fix missing imagemagick dependency
Date: Mon, 22 Dec 2025 03:01:05 +0000
Message-ID: <473151.patch.9632d54b48ec@nixpkgs.nixlore.dev>
In-Reply-To: <473151@nixpkgs.nixlore.dev>
References: <473151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473151/commits/9632d54b48ec607b06f1358720a7a8bc52f7b37d
X-GitHub-Login: jakubrpawlowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: kylosus <jokersus.cava@gmail.com>
Co-authored-by: Aleksana <me@aleksana.moe>
(cherry picked from commit 6823b3173631183967fb13de498a9d3e7952b1db)
---
 pkgs/by-name/py/pywal16/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/py/pywal16/package.nix b/pkgs/by-name/py/pywal16/package.nix
index 69eae9a177d2..0dc83e2f706f 100644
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
