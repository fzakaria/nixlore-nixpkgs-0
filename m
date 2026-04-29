From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] electron_41: allow Yarn 4.14 lockfile migration
Date: Wed, 29 Apr 2026 22:23:23 +0000
Message-ID: <514877.patch.92fe7e113bb1@nixpkgs.nixlore.dev>
In-Reply-To: <514877@nixpkgs.nixlore.dev>
References: <514877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514877/commits/92fe7e113bb1f95f2e16f1548180ec00e031235b
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Can H. Tartanoglu <gpg@rotas.mozmail.com>
---
 pkgs/development/tools/electron/common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
index ec3f4fe34b46..a98aca9d130d 100644
--- a/pkgs/development/tools/electron/common.nix
+++ b/pkgs/development/tools/electron/common.nix
@@ -186,6 +186,9 @@ in
   + ''
     (
       cd electron
+      if YARN_IGNORE_PATH=1 yarn config get approvedGitRepositories >/dev/null 2>&1; then
+        printf '\napprovedGitRepositories: [ "**" ]\n' >> .yarnrc.yml
+      fi
       YARN_ENABLE_SCRIPTS=0 yarnBerryConfigHook
     )
     (
