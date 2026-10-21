From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] openbsd.rc: install protocol and service databases
Date: Wed, 21 Oct 2026 21:27:49 +0000
Message-ID: <577026.patch.7b5e05672781@nixpkgs.nixlore.dev>
In-Reply-To: <577026@nixpkgs.nixlore.dev>
References: <577026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577026/commits/7b5e056727810a9f6e4e51ed210e5295aff7600c
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ship OpenBSD's network databases alongside rc and netstart so libc and PF
can resolve protocol aliases such as icmp6 and carp.

Built openbsd.rc for x86_64-openbsd and checked the installed databases.

Assisted-by: Codex (gpt-6.1-sol)
---
 pkgs/os-specific/bsd/openbsd/pkgs/rc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/rc/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/rc/package.nix
index 5e7f8c1e0a46..bb358eb5e7ee 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/rc/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/rc/package.nix
@@ -14,7 +14,7 @@ mkDerivation {
 
   installPhase = ''
     mkdir -p $out/etc/rc.d
-    cp rc netstart $out/etc
+    cp rc netstart protocols services $out/etc
     cp rc.d/rc.subr $out/etc/rc.d
     chmod +x $out/etc/rc
   '';
