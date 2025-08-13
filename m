From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dropbear: disable wtmp when using musl
Date: Wed, 13 Aug 2025 11:08:20 +0000
Message-ID: <433353.patch.ba1429553adc@nixpkgs.nixlore.dev>
In-Reply-To: <433353@nixpkgs.nixlore.dev>
References: <433353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433353/commits/ba1429553adc1f0bdd089ed1f2ac5aa22d2e4ab1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WTMP is not available when using musl libc, so disable it in dropbear
builds.

(cherry picked from commit 7d2a2e33dbfb0f250efc3e01911674a2f8bd9f77)
---
 pkgs/by-name/dr/dropbear/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/dr/dropbear/package.nix b/pkgs/by-name/dr/dropbear/package.nix
index 06c2117bf19f..759805c761a2 100644
--- a/pkgs/by-name/dr/dropbear/package.nix
+++ b/pkgs/by-name/dr/dropbear/package.nix
@@ -32,6 +32,11 @@ stdenv.mkDerivation rec {
     (lib.concatStringsSep " ")
   ];
 
+  configureFlags = lib.optionals stdenv.hostPlatform.isMusl [
+    "--enable-wtmp=no"
+    "--enable-wtmpx=no"
+  ];
+
   # https://www.gnu.org/software/make/manual/html_node/Libraries_002fSearch.html
   preConfigure = ''
     makeFlagsArray=(
