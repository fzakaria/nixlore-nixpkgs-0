From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3.pkgs.gotify: mark as broken
Date: Sat, 21 Feb 2026 06:32:30 +0000
Message-ID: <492682.patch.49d67b89acbf@nixpkgs.nixlore.dev>
In-Reply-To: <492682@nixpkgs.nixlore.dev>
References: <492682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492682/commits/49d67b89acbf3d92a22a73d96d4f23028f6184da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gotify/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/gotify/default.nix b/pkgs/development/python-modules/gotify/default.nix
index ff964c5b4e30..31f2f3a79e20 100644
--- a/pkgs/development/python-modules/gotify/default.nix
+++ b/pkgs/development/python-modules/gotify/default.nix
@@ -66,5 +66,7 @@ buildPythonPackage rec {
     maintainers = [
       lib.maintainers.joblade
     ];
+    # https://github.com/d-k-bo/python-gotify/issues/6
+    broken = lib.versionAtLeast gotify-server.version "2.9.0";
   };
 }
