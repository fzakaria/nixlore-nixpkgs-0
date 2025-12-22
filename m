From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/linux: make it explicit that we do not accept new kernel flavors
Date: Mon, 22 Dec 2025 15:17:20 +0000
Message-ID: <473318.patch.208c4319f299@nixpkgs.nixlore.dev>
In-Reply-To: <473318@nixpkgs.nixlore.dev>
References: <473318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473318/commits/208c4319f2994cacad655b6b0790b02586d7a3f3
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far, this rule was only a comment in the `linux-kernels.nix`[1],
better make it explicit in our manual.

[1] https://github.com/NixOS/nixpkgs/blob/f74c64bacf35f0be2c781de68afc2c84a8c54ea1/pkgs/top-level/linux-kernels.nix#L91
---
 doc/packages/linux.section.md | 6 ++++++
 doc/redirects.json            | 3 +++
 2 files changed, 9 insertions(+)

diff --git a/doc/packages/linux.section.md b/doc/packages/linux.section.md
index 9722b22fd2f5..4c2ec2fb63c0 100644
--- a/doc/packages/linux.section.md
+++ b/doc/packages/linux.section.md
@@ -158,3 +158,9 @@ The change gets submitted like this:
   * Keep the previously latest kernel until its mainline counterpart gets removed.
     After that `linux_hardened` points to the latest LTS supported by hardened.
 * __SQUASH__ the changes into the `linux_X_Y_hardened: init at …` commit.
+
+### Policy for accepting new kernel flavours {#sec-linux-new-kernels}
+
+No new downstream kernels are accepted into nixpkgs. That includes kernels that use the mainline
+sourcetree, but a different configuration. Kernels for extended hardware support should go
+to [nixos-hardware](github.com/NixOS/nixos-hardware) instead.
diff --git a/doc/redirects.json b/doc/redirects.json
index ffa10799fa6f..e7499552d8e7 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -4395,6 +4395,9 @@
   "sec-linux-kernel-developing-modules": [
     "index.html#sec-linux-kernel-developing-modules"
   ],
+  "sec-linux-new-kernels": [
+    "index.html#sec-linux-new-kernels"
+  ],
   "ex-edit-compile-run-kernel-modules": [
     "index.html#ex-edit-compile-run-kernel-modules"
   ],
