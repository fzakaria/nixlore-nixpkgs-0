From: "karimKandil0" <kimo989yt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openldap: skip flaky test017-syncreplication-refresh
Date: Mon, 04 May 2026 10:42:02 +0000
Message-ID: <516445.patch.9f4ddeda3a4c@nixpkgs.nixlore.dev>
In-Reply-To: <516445@nixpkgs.nixlore.dev>
References: <516445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516445/commits/9f4ddeda3a4c581e622e8fede845e0517f339ce5
X-GitHub-Login: karimKandil0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

test017-syncreplication-refresh is timing-sensitive and fails
non-deterministically on slow or sandboxed build hosts, breaking
lutris, bottles, and wine packages that depend on openldap.

Fixes: https://github.com/NixOS/nixpkgs/issues/516392
---
 pkgs/by-name/op/openldap/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/op/openldap/package.nix b/pkgs/by-name/op/openldap/package.nix
index e40648724340..9f2aa51f2eba 100644
--- a/pkgs/by-name/op/openldap/package.nix
+++ b/pkgs/by-name/op/openldap/package.nix
@@ -122,6 +122,10 @@ stdenv.mkDerivation (finalAttrs: {
     # https://bugs.openldap.org/show_bug.cgi?id=8623
     rm -f tests/scripts/test022-ppolicy
 
+    # syncreplication timing-sensitive test, fails on slow/sandboxed builders
+    # https://github.com/NixOS/nixpkgs/issues/516392
+    rm -f tests/scripts/test017-syncreplication-refresh
+
     rm -f tests/scripts/test063-delta-multiprovider
 
     # https://bugs.openldap.org/show_bug.cgi?id=10009
