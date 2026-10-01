From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/postfix: remove setgid from sendmail wrapper
Date: Thu, 01 Oct 2026 09:24:35 +0000
Message-ID: <568959.patch.be3c7b64ba35@nixpkgs.nixlore.dev>
In-Reply-To: <568959@nixpkgs.nixlore.dev>
References: <568959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568959/commits/be3c7b64ba351d7dba2af88c52772f5960865b2f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

postfix's sendmail is not supposed to be setgid or setuid as noted in
it's manpage:

> By design, this program is not set-user (or group) id.  It is
> prepared to handle message content from untrusted, possibly remote,
> users.
---
 nixos/modules/services/mail/postfix.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
index cfc6a08895d1..a029814b7c74 100644
--- a/nixos/modules/services/mail/postfix.nix
+++ b/nixos/modules/services/mail/postfix.nix
@@ -892,9 +892,9 @@ in
           program = "sendmail";
           source = lib.getExe' cfg.package "sendmail";
           owner = "root";
-          group = setgidGroup;
+          group = "root";
           setuid = false;
-          setgid = true;
+          setgid = false;
         };
 
         security.wrappers.mailq = {
