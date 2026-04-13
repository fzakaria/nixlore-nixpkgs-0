From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Mon, 13 Apr 2026 09:22:33 +0000
Message-ID: <500271.c4235285655@nixpkgs.nixlore.dev>
In-Reply-To: <500271@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#issuecomment-4235285655
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this works locally

```
diff --git a/nixos/tests/gitlab/gitlab.nix b/nixos/tests/gitlab/gitlab.nix
index 762d0a572854..5f06b3b0a7b3 100644
--- a/nixos/tests/gitlab/gitlab.nix
+++ b/nixos/tests/gitlab/gitlab.nix
@@ -75,7 +75,11 @@ in

         services.dovecot2 = {
           enable = true;
-          enableImap = true;
+          settings = {
+            dovecot_config_version = "2.4.3";
+            dovecot_storage_version = "2.4.3";
+            protocols.imap = true;
+          };
         };

         systemd.services.gitlab-backup.environment.BACKUP = "dump";
```
