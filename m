From: =?utf-8?q?Philippe_H=C3=BCrlimann?= <p@hurlimann.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/vsftpd: enable vsftpd pam service to fix/workaround 5aa9012 regression
Date: Mon, 25 May 2026 20:17:05 +0000
Message-ID: <524171.patch.f6ebec3edc2d@nixpkgs.nixlore.dev>
In-Reply-To: <524171@nixpkgs.nixlore.dev>
References: <524171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524171/commits/f6ebec3edc2d20b41b3696ba4119a8b18e9bdf76
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4fc18e625503348d321e2ae4819f8205ae6e8e69)
---
 nixos/tests/vsftpd.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/vsftpd.nix b/nixos/tests/vsftpd.nix
index f3bd182a3748..543510f26281 100644
--- a/nixos/tests/vsftpd.nix
+++ b/nixos/tests/vsftpd.nix
@@ -4,6 +4,8 @@
 
   nodes = {
     server = {
+      security.pam.services.vsftpd.enable = true;
+
       services.vsftpd = {
         enable = true;
         userlistDeny = false;
