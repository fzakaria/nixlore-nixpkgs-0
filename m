From: "Joachim Ernst" <joachim.ernst@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exim: fix opendmarc build with gcc15
Date: Mon, 05 Jan 2026 14:34:44 +0000
Message-ID: <477172.patch.c1e5acee37ba@nixpkgs.nixlore.dev>
In-Reply-To: <477172@nixpkgs.nixlore.dev>
References: <477172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477172/commits/c1e5acee37bae116c81a204f532b42df07536643
X-GitHub-Login: helsinki-Jo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exim/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ex/exim/package.nix b/pkgs/by-name/ex/exim/package.nix
index b7774c1925a9..2e9e2e6d80c7 100644
--- a/pkgs/by-name/ex/exim/package.nix
+++ b/pkgs/by-name/ex/exim/package.nix
@@ -144,6 +144,7 @@ stdenv.mkDerivation rec {
       ${lib.optionalString enableDMARC ''
         s:^# \(SUPPORT_DMARC\)=.*:\1=yes:
         s:^# \(LDFLAGS += -lopendmarc\):\1:
+        s:^# \(LDFLAGS += -lopendmarc\):a CFLAGS +=-std=gcc17:
       ''}
       ${lib.optionalString enableRedis ''
         s:^# \(LOOKUP_REDIS=yes\)$:\1:
