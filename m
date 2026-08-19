From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/testing: skip `systemd-machine-id-commit` on nspawn containers
Date: Wed, 19 Aug 2026 19:39:51 +0000
Message-ID: <554436.patch.f67746ace6b5@nixpkgs.nixlore.dev>
In-Reply-To: <554436@nixpkgs.nixlore.dev>
References: <554436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554436/commits/f67746ace6b58da0b613dfe3a81100dd40088d90
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A test container is discarded when the build ends, so the persistent machine
id the unit writes is never read: nothing orders itself after it, and the only
reference to it is `sysinit.target.wants`.

Assisted-by: Claude:claude-opus-5
---
 nixos/lib/testing/nodes.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
index 6a90990b1829..335c21efd80e 100644
--- a/nixos/lib/testing/nodes.nix
+++ b/nixos/lib/testing/nodes.nix
@@ -112,6 +112,11 @@ let
         # is a cleaner fix than explicitly adding 'gzip' to systemPackages.
         documentation.info.enable = lib.mkDefault false;
 
+        systemd.suppressedSystemUnits = [
+          # containers are discarded afterwards, so they need no persistent id
+          "systemd-machine-id-commit.service"
+        ];
+
         # Gross, insecure hack to make login work. See above.
         security.pam.services.login = {
           text = ''
