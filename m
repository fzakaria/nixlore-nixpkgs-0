From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] openbsd.rc: install netstart
Date: Wed, 21 Oct 2026 21:48:10 +0000
Message-ID: <577039.patch.4a8ceef0a570@nixpkgs.nixlore.dev>
In-Reply-To: <577039@nixpkgs.nixlore.dev>
References: <577039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577039/commits/4a8ceef0a570cef1c41cc13094a010cf95f6f22f
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install the native network setup script called by rc.
It configures loopback as well as interfaces and routes.

Assisted-by: Codex (gpt-6.1-sol)
---
 pkgs/os-specific/bsd/openbsd/pkgs/rc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/rc/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/rc/package.nix
index 8ae9086b92ec..5e7f8c1e0a46 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/rc/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/rc/package.nix
@@ -14,7 +14,7 @@ mkDerivation {
 
   installPhase = ''
     mkdir -p $out/etc/rc.d
-    cp rc $out/etc
+    cp rc netstart $out/etc
     cp rc.d/rc.subr $out/etc/rc.d
     chmod +x $out/etc/rc
   '';
