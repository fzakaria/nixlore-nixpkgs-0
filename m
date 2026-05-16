From: =?utf-8?q?Philippe_H=C3=BCrlimann?= <p@hurlimann.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/vsftpd: enable vsftpd pam service to fix/workaround 5aa9012 regression
Date: Sat, 16 May 2026 14:02:47 +0000
Message-ID: <520930.patch.4fc18e625503@nixpkgs.nixlore.dev>
In-Reply-To: <520930@nixpkgs.nixlore.dev>
References: <520930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520930/commits/4fc18e625503348d321e2ae4819f8205ae6e8e69
X-GitHub-Login: p-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
