From: "Jeremy Fleischman" <jeremyfleischman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/test-instrumentation: fix rotten comment about the backdoor
Date: Fri, 12 Dec 2025 21:04:41 +0000
Message-ID: <470245.patch.545712933a0c@nixpkgs.nixlore.dev>
In-Reply-To: <470245@nixpkgs.nixlore.dev>
References: <470245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470245/commits/545712933a0c4e58ce246d1711230a6a01abc975
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This comment hasn't been accurate for a long time:

- In 363806e89ba1e638b0459a2eb8b30bad8189d370, we stopped using port 514
- In be0fca57810cf2c342dc15d0f034622fde8c3684, we started using qemu's
  paravirtualised console device for the backdoor (`/dev/hvc0`)
---
 nixos/modules/testing/test-instrumentation.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/testing/test-instrumentation.nix b/nixos/modules/testing/test-instrumentation.nix
index 8461a7472d2b..3ec4fdc0e2a0 100644
--- a/nixos/modules/testing/test-instrumentation.nix
+++ b/nixos/modules/testing/test-instrumentation.nix
@@ -1,5 +1,5 @@
 # This module allows the test driver to connect to the virtual machine
-# via a root shell attached to port 514.
+# via a root shell attached to a virtio console.
 
 {
   options,
