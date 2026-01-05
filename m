From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tiledb: remove unused libpqxx dependency
Date: Mon, 05 Jan 2026 22:13:14 +0000
Message-ID: <477298.patch.1685f528546e@nixpkgs.nixlore.dev>
In-Reply-To: <477298@nixpkgs.nixlore.dev>
References: <477298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477298/commits/1685f528546ed3f7ecdec5e8a3bcf582efe16a21
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why this was added since even during init of tiledb it
doesn't seem like it was depending on this.

Built with __contentAddressed = true; and it ended up being the exact same hash
for both of the builds (with and without libpqxx).

So fairly confident there is no difference.
---
 pkgs/by-name/ti/tiledb/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ti/tiledb/package.nix b/pkgs/by-name/ti/tiledb/package.nix
index 834048882e0f..fdaa67907cc7 100644
--- a/pkgs/by-name/ti/tiledb/package.nix
+++ b/pkgs/by-name/ti/tiledb/package.nix
@@ -12,7 +12,6 @@
   onetbb,
   openssl,
   boost,
-  libpqxx,
   clang-tools,
   catch2_3,
   python3,
@@ -110,7 +109,6 @@ stdenv.mkDerivation rec {
     onetbb
     openssl
     boost
-    libpqxx
     libpng
     file
     rapidcheck'
