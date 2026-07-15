From: "Pascal Wittmann" <pascal.wittmann@red6-es.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pam_ssh_agent_auth: fix runtime error on aarch64
Date: Wed, 15 Jul 2026 08:04:06 +0000
Message-ID: <542146.patch.3371c67cfb83@nixpkgs.nixlore.dev>
In-Reply-To: <542146@nixpkgs.nixlore.dev>
References: <542146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542146/commits/3371c67cfb836ef494b4bed5540f3a97546682f0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

credits for this clean fix go to @gshpychka

closes #386392

(cherry picked from commit 0a5a53a63a827e38b3680b9680f45884e0cc2e47)
---
 pkgs/by-name/pa/pam_ssh_agent_auth/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pa/pam_ssh_agent_auth/package.nix b/pkgs/by-name/pa/pam_ssh_agent_auth/package.nix
index 6ba71b483e24..45f7a5b5cfcc 100644
--- a/pkgs/by-name/pa/pam_ssh_agent_auth/package.nix
+++ b/pkgs/by-name/pa/pam_ssh_agent_auth/package.nix
@@ -88,6 +88,8 @@ stdenv.mkDerivation rec {
     "--with-cflags=-I$PWD"
   ];
 
+  makeFlags = [ "LD=$(CC)" ];
+
   prePatch = "cp -r ${ed25519-donna}/. ed25519-donna/.";
 
   enableParallelBuilding = true;
