From: "Julien Moutinho" <julm+nixpkgs@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildFHSEnvBubblewrap: unmute ldconfig
Date: Sun, 14 Sep 2025 00:51:08 +0000
Message-ID: <442783.patch.a3bf192f1dee@nixpkgs.nixlore.dev>
In-Reply-To: <442783@nixpkgs.nixlore.dev>
References: <442783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442783/commits/a3bf192f1dee935debc31292b774b3586b76bf7e
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/build-fhsenv-bubblewrap/container-init.cc | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/container-init.cc b/pkgs/build-support/build-fhsenv-bubblewrap/container-init.cc
index 82c1cb57ed5a..cd9ad6a77de3 100644
--- a/pkgs/build-support/build-fhsenv-bubblewrap/container-init.cc
+++ b/pkgs/build-support/build-fhsenv-bubblewrap/container-init.cc
@@ -37,7 +37,6 @@ int main(int, const char *argv[]) {
   char *ldconfig_envp[] = {NULL};
   posix_spawn_file_actions_t action;
   posix_spawn_file_actions_init(&action);
-  posix_spawn_file_actions_addopen (&action, STDERR_FILENO, "/dev/null", O_WRONLY|O_APPEND, 0);
   if ((e = posix_spawn(&pid, ldconfig_argv[0], &action, NULL,
                        (char *const *)ldconfig_argv, ldconfig_envp))) {
     fprintf(stderr, "Failed to run ldconfig: %s\n", strerror(e));
