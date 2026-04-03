From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] run diskutil
Date: Fri, 03 Apr 2026 22:41:57 +0000
Message-ID: <506425.patch.a6994aa05d87@nixpkgs.nixlore.dev>
In-Reply-To: <506425@nixpkgs.nixlore.dev>
References: <506425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506425/commits/a6994aa05d874c8e7a82b7f884f15698a80bbcb0
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/actions/checkout/action.yml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/.github/actions/checkout/action.yml b/.github/actions/checkout/action.yml
index ec878ba389f9..f146fbb414b7 100644
--- a/.github/actions/checkout/action.yml
+++ b/.github/actions/checkout/action.yml
@@ -99,7 +99,9 @@ runs:
           await run('mkdir', 'nixpkgs')
           switch (process.env.RUNNER_OS) {
             case 'macOS':
+              await run('sudo', 'diskutil', 'list')
               await run('sudo', 'mount_tmpfs', 'nixpkgs')
+              await run('sudo', 'diskutil', 'list')
               break
             case 'Linux':
               await run('sudo', 'mount', '-t', 'tmpfs', 'tmpfs', 'nixpkgs')
