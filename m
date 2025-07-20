From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doc: clarify scope of debugHook feature in the test driver
Date: Sun, 20 Jul 2025 13:47:58 +0000
Message-ID: <426935.patch.9372904a3594@nixpkgs.nixlore.dev>
In-Reply-To: <426935@nixpkgs.nixlore.dev>
References: <426935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426935/commits/9372904a3594893bb21ae36e1de03c7d3bf6776b
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed with tfc before, it's probably better in most cases to try
the interactive test-driver with the SSH backdoor first and resort to
this feature for flaky tests.
---
 .../manual/development/writing-nixos-tests.section.md    | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
index f69ea279abb5..9751dbd7ff49 100644
--- a/nixos/doc/manual/development/writing-nixos-tests.section.md
+++ b/nixos/doc/manual/development/writing-nixos-tests.section.md
@@ -343,6 +343,15 @@ source: @NIXOS_TEST_OPTIONS_JSON@
 
 ## Accessing VMs in the sandbox with SSH {#sec-test-sandbox-breakpoint}
 
+::: {.note}
+For debugging with SSH access into the machines, it's recommended to try using
+[the interactive driver](#sec-running-nixos-tests-interactively) with its
+[SSH backdoor](#sec-nixos-test-ssh-access) first.
+
+This feature is mostly intended to debug flaky test failures that aren't
+reproducible elsewhere.
+:::
+
 As explained in [](#sec-nixos-test-ssh-access), it's possible to configure an
 SSH backdoor based on AF_VSOCK. This can be used to SSH into a VM of a running
 build in a sandbox.
