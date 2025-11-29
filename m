From: "George Huebner" <george@feyor.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] giac: disable libc++ hardening
Date: Sat, 29 Nov 2025 21:21:30 +0000
Message-ID: <466379.patch.5eaedc38d6df@nixpkgs.nixlore.dev>
In-Reply-To: <466379@nixpkgs.nixlore.dev>
References: <466379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466379/commits/5eaedc38d6dfe17af25e34d5067c1bff4fd2a75b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit aa528432f4f5bf41ecf3225045ffeb09cb1d447a)
---
 pkgs/by-name/gi/giac/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gi/giac/package.nix b/pkgs/by-name/gi/giac/package.nix
index 410cae74a7e2..b6683c2d8622 100644
--- a/pkgs/by-name/gi/giac/package.nix
+++ b/pkgs/by-name/gi/giac/package.nix
@@ -192,6 +192,9 @@ stdenv.mkDerivation rec {
     "--disable-micropy"
   ];
 
+  # https://github.com/NixOS/nixpkgs/pull/463804
+  hardeningDisable = [ "libcxxhardeningfast" ];
+
   postInstall = ''
     # example Makefiles contain the full path to some commands
     # notably texlive, and we don't want texlive to become a runtime
