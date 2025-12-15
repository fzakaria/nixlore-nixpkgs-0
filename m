From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] doc/linux: add realtime update documentation
Date: Mon, 15 Dec 2025 18:18:02 +0000
Message-ID: <471091.patch.0445d9535fe3@nixpkgs.nixlore.dev>
In-Reply-To: <471091@nixpkgs.nixlore.dev>
References: <471091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471091/commits/0445d9535fe3d2a189c5b64de5cf7dc24397903d
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/packages/linux.section.md | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/doc/packages/linux.section.md b/doc/packages/linux.section.md
index 9722b22fd2f5..87adc119d49f 100644
--- a/doc/packages/linux.section.md
+++ b/doc/packages/linux.section.md
@@ -154,6 +154,11 @@ The change gets submitted like this:
     `linux_X_Y_hardened = hardenedKernelFor kernels.linux_X_Y { };` in the `packages`-section.
   * Make sure to remove the hardened variant of the previous kernel version unless it's LTS.
     We only support the latest and latest LTS version of hardened.
+* If a new LTS is availabe:
+  * Instantiate a `linux_rt_X_Y = realtimeKernelsFor kernels.linux_X_Y { };` in `kernels` and
+    `linux_rt_X_Y = realtimeKernelFor kernels.linux_rt_X_Y { };` in the `packages`-section.
+  * Make sure to remove the realtime variant of the previous kernel version unless it's LTS.
+    We only support the latest and latest LTS version of realtime.
 * If no new hardened kernel is available:
   * Keep the previously latest kernel until its mainline counterpart gets removed.
     After that `linux_hardened` points to the latest LTS supported by hardened.
