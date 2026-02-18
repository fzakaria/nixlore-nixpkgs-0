From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpv: set pname and version
Date: Wed, 18 Feb 2026 09:20:47 +0000
Message-ID: <491690.patch.b02def08bd4d@nixpkgs.nixlore.dev>
In-Reply-To: <491690@nixpkgs.nixlore.dev>
References: <491690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491690/commits/b02def08bd4d438bacabe8545cbb722140dcce6c
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpv/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mp/mpv/package.nix b/pkgs/by-name/mp/mpv/package.nix
index fcd9accab107..d08eaaae4562 100644
--- a/pkgs/by-name/mp/mpv/package.nix
+++ b/pkgs/by-name/mp/mpv/package.nix
@@ -104,7 +104,8 @@ let
   );
 in
 symlinkJoin {
-  name = "mpv-with-scripts-${mpv-unwrapped.version}";
+  pname = "mpv-with-scripts";
+  inherit (mpv-unwrapped) version;
 
   # TODO: don't link all mpv outputs
   paths = [ mpv-unwrapped.all ];
