From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] run mount to list devices
Date: Fri, 03 Apr 2026 22:41:59 +0000
Message-ID: <506425.patch.f27978109570@nixpkgs.nixlore.dev>
In-Reply-To: <506425@nixpkgs.nixlore.dev>
References: <506425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506425/commits/f279781095705273d97da4a6b5a128866df85ca8
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/actions/checkout/action.yml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/.github/actions/checkout/action.yml b/.github/actions/checkout/action.yml
index f146fbb414b7..32910cd432b3 100644
--- a/.github/actions/checkout/action.yml
+++ b/.github/actions/checkout/action.yml
@@ -99,9 +99,13 @@ runs:
           await run('mkdir', 'nixpkgs')
           switch (process.env.RUNNER_OS) {
             case 'macOS':
+              await run('echo', 'pre-mount_tmpfs')
               await run('sudo', 'diskutil', 'list')
+              await run('sudo', 'mount')
               await run('sudo', 'mount_tmpfs', 'nixpkgs')
+              await run('echo', 'post-mount_tmpfs')
               await run('sudo', 'diskutil', 'list')
+              await run('sudo', 'mount')
               break
             case 'Linux':
               await run('sudo', 'mount', '-t', 'tmpfs', 'tmpfs', 'nixpkgs')
