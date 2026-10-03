From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gitlab: Fix broken backup test
Date: Sat, 03 Oct 2026 14:09:09 +0000
Message-ID: <569841.patch.7e5fcf373ab5@nixpkgs.nixlore.dev>
In-Reply-To: <569841@nixpkgs.nixlore.dev>
References: <569841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569841/commits/7e5fcf373ab5f33a4f22e98c195e2a399eb4ce05
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The backup service was changed to a oneshot in #468080, but the test
still expected it to be a simple service. Update this to unbreak the
test.
---
 nixos/tests/gitlab/gitlab.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/tests/gitlab/gitlab.nix b/nixos/tests/gitlab/gitlab.nix
index 14c65a0f3c9d..9461d8b953a6 100644
--- a/nixos/tests/gitlab/gitlab.nix
+++ b/nixos/tests/gitlab/gitlab.nix
@@ -472,7 +472,6 @@ in
     + test true
     + ''
       gitlab.systemctl("start gitlab-backup.service")
-      gitlab.wait_for_unit("gitlab-backup.service")
       gitlab.wait_for_file("${nodes.gitlab.services.gitlab.statePath}/backup/dump_gitlab_backup.tar")
       gitlab.systemctl("stop postgresql gitlab-config.service gitlab.target")
       gitlab.succeed(
