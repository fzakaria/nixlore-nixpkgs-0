From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] moar
Date: Fri, 03 Apr 2026 22:42:01 +0000
Message-ID: <506425.patch.2a12492940b0@nixpkgs.nixlore.dev>
In-Reply-To: <506425@nixpkgs.nixlore.dev>
References: <506425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506425/commits/2a12492940b0fac2e4fcabaad8c014c4b5456a73
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/actions/checkout/action.yml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/.github/actions/checkout/action.yml b/.github/actions/checkout/action.yml
index 32910cd432b3..627bd55b0ccd 100644
--- a/.github/actions/checkout/action.yml
+++ b/.github/actions/checkout/action.yml
@@ -102,10 +102,14 @@ runs:
               await run('echo', 'pre-mount_tmpfs')
               await run('sudo', 'diskutil', 'list')
               await run('sudo', 'mount')
+              await run('sudo', 'df', '-h')
+
               await run('sudo', 'mount_tmpfs', 'nixpkgs')
+              
               await run('echo', 'post-mount_tmpfs')
               await run('sudo', 'diskutil', 'list')
               await run('sudo', 'mount')
+              await run('sudo', 'df', '-h')
               break
             case 'Linux':
               await run('sudo', 'mount', '-t', 'tmpfs', 'tmpfs', 'nixpkgs')
