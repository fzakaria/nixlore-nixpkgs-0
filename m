From: "Andreas Hartmann" <hartan@7x.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doc/nixos-tests: Clarify preconditions for `enableDebugHook`
Date: Fri, 25 Sep 2026 12:54:58 +0000
Message-ID: <566839.patch.2bbca8d4f8cc@nixpkgs.nixlore.dev>
In-Reply-To: <566839@nixpkgs.nixlore.dev>
References: <566839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566839/commits/2bbca8d4f8ccf8aa345f97002c4535de42b032e6
X-GitHub-Login: har7an
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes readers immediately aware of common pitfalls when attempting
to perform interactive NixOS test debugging.
---
 nixos/lib/testing/run.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/lib/testing/run.nix b/nixos/lib/testing/run.nix
index 25372bd23bdd..0e5a7a96c471 100644
--- a/nixos/lib/testing/run.nix
+++ b/nixos/lib/testing/run.nix
@@ -102,6 +102,11 @@ in
         hook into the sandbox to connect with either the test driver via
         `socat readline tcp:127.0.0.1:4444` or with the VMs via SSH and vsocks
         (see also `sshBackdoor.enable`).
+
+        When using this option, consider running tests with build log output
+        enabled and without remote builders. Otherwise you will not see the
+        command required to attach to the test controller, and you cannot
+        connect to the test controller, respectively.
       '';
     };
 
