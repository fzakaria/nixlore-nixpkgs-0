From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gitlab: remove RemainAfterExit=true from backup service
Date: Thu, 01 Oct 2026 13:09:20 +0000
Message-ID: <569026.patch.df9e185612ce@nixpkgs.nixlore.dev>
In-Reply-To: <569026@nixpkgs.nixlore.dev>
References: <569026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569026/commits/df9e185612ceea475e619605fc634a77d3410977
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know why I added this, but it's definitely wrong: it prevents
the backup service from being started again when the timer elapses
again!

Sorry for the major oversight.
---
 nixos/modules/services/misc/gitlab/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/misc/gitlab/default.nix b/nixos/modules/services/misc/gitlab/default.nix
index 804c80cf88dc..395d78883071 100644
--- a/nixos/modules/services/misc/gitlab/default.nix
+++ b/nixos/modules/services/misc/gitlab/default.nix
@@ -1801,7 +1801,6 @@ in
         Slice = "system-gitlab.slice";
         ExecStart = "${gitlab-rake}/bin/gitlab-rake gitlab:backup:create";
         Type = "oneshot";
-        RemainAfterExit = true;
       };
     };
 
