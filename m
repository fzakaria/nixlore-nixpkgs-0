From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/postfix: remove setgid from sendmail wrapper, drop mailq wrapper
Date: Mon, 05 Oct 2026 23:46:17 +0000
Message-ID: <570671.patch.f208b7d2627b@nixpkgs.nixlore.dev>
In-Reply-To: <570671@nixpkgs.nixlore.dev>
References: <570671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570671/commits/f208b7d2627b7330def77d3a02a71acee53d20d6
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

postfix's sendmail is not supposed to be setgid or setuid as noted in
it's manpage:

> By design, this program is not set-user (or group) id.  It is
> prepared to handle message content from untrusted, possibly remote,
> users.

mailq is a symlink to sendmail and shouldn't have it's own wrapper
at all.
---
 nixos/modules/services/mail/postfix.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
index cfc6a08895d1..9caba0a34355 100644
--- a/nixos/modules/services/mail/postfix.nix
+++ b/nixos/modules/services/mail/postfix.nix
@@ -892,18 +892,9 @@ in
           program = "sendmail";
           source = lib.getExe' cfg.package "sendmail";
           owner = "root";
-          group = setgidGroup;
-          setuid = false;
-          setgid = true;
-        };
-
-        security.wrappers.mailq = {
-          program = "mailq";
-          source = lib.getExe' cfg.package "mailq";
-          owner = "root";
-          group = setgidGroup;
+          group = "root";
           setuid = false;
-          setgid = true;
+          setgid = false;
         };
 
         security.wrappers.postqueue = {
