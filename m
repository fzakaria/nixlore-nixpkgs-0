From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gitlab: make backup service oneshot
Date: Fri, 05 Dec 2025 12:30:54 +0000
Message-ID: <468080.patch.c2fd1e94a51a@nixpkgs.nixlore.dev>
In-Reply-To: <468080@nixpkgs.nixlore.dev>
References: <468080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468080/commits/c2fd1e94a51a8aab642a85156bc3275062eff7bf
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This means that the service won't be considered started until the main
process has exited, which allows configuring other services to start
only after the backup has completed.
---
 nixos/modules/services/misc/gitlab/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/misc/gitlab/default.nix b/nixos/modules/services/misc/gitlab/default.nix
index c5bb1d6d56b4..804c80cf88dc 100644
--- a/nixos/modules/services/misc/gitlab/default.nix
+++ b/nixos/modules/services/misc/gitlab/default.nix
@@ -1800,6 +1800,8 @@ in
         Group = cfg.group;
         Slice = "system-gitlab.slice";
         ExecStart = "${gitlab-rake}/bin/gitlab-rake gitlab:backup:create";
+        Type = "oneshot";
+        RemainAfterExit = true;
       };
     };
 
