From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] finit: enable keventd functionality
Date: Wed, 10 Sep 2025 18:27:48 +0000
Message-ID: <441850.patch.ced4e68950af@nixpkgs.nixlore.dev>
In-Reply-To: <441850@nixpkgs.nixlore.dev>
References: <441850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441850/commits/ced4e68950af82bd36101f1b56da02324efc0941
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/finit/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fi/finit/package.nix b/pkgs/by-name/fi/finit/package.nix
index 580a6ca97114..0993428521b1 100644
--- a/pkgs/by-name/fi/finit/package.nix
+++ b/pkgs/by-name/fi/finit/package.nix
@@ -53,6 +53,9 @@ stdenv.mkDerivation (finalAttrs: {
 
     # minimal replacement for systemd notification library
     "--with-libsystemd"
+
+    # monitor kernel events, like ac power status
+    "--with-keventd"
   ];
 
   env.NIX_CFLAGS_COMPILE = toString [
