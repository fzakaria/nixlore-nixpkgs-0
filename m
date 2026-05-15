From: "wigust" <wigust@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/vsftpd: cannot log in with `localUsers` configured
Date: Fri, 15 May 2026 07:58:38 +0000
Message-ID: <515531.c4458081441@nixpkgs.nixlore.dev>
In-Reply-To: <515531@nixpkgs.nixlore.dev>
References: <515531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515531#issuecomment-4458081441
X-GitHub-Login: wigust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test suite currently fails without @Majiir fix:
```diff
diff --git a/nixos/tests/vsftpd.nix b/nixos/tests/vsftpd.nix
index f3bd182a3748..31183b324f6f 100644
--- a/nixos/tests/vsftpd.nix
+++ b/nixos/tests/vsftpd.nix
@@ -13,6 +13,7 @@
         localRoot = "/tmp";
       };
       networking.firewall.enable = false;
+      security.pam.services.vsftpd.enable = true;
 
       users = {
         users.ftp-test-user = {
```
