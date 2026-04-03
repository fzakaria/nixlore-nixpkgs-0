From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] maybe??
Date: Fri, 03 Apr 2026 22:42:03 +0000
Message-ID: <506425.patch.62ff2f068d71@nixpkgs.nixlore.dev>
In-Reply-To: <506425@nixpkgs.nixlore.dev>
References: <506425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506425/commits/62ff2f068d71b535c75a944d4080ba41134319f6
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/actions/checkout/action.yml | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/.github/actions/checkout/action.yml b/.github/actions/checkout/action.yml
index 627bd55b0ccd..993594c3996c 100644
--- a/.github/actions/checkout/action.yml
+++ b/.github/actions/checkout/action.yml
@@ -100,14 +100,12 @@ runs:
           switch (process.env.RUNNER_OS) {
             case 'macOS':
               await run('echo', 'pre-mount_tmpfs')
-              await run('sudo', 'diskutil', 'list')
               await run('sudo', 'mount')
               await run('sudo', 'df', '-h')
 
               await run('sudo', 'mount_tmpfs', 'nixpkgs')
-              
+
               await run('echo', 'post-mount_tmpfs')
-              await run('sudo', 'diskutil', 'list')
               await run('sudo', 'mount')
               await run('sudo', 'df', '-h')
               break
@@ -144,3 +142,6 @@ runs:
               await rm('pin-bump.patch')
             }
           }
+
+          await run('echo', 'final disk usage')
+          await run('sudo', 'df', '-h')
