From: =?utf-8?q?Gabriel_N=C3=BCtzi?= <gnuetzi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/28] fix: down scale the VM to 5Gbi (works)
Date: Mon, 08 Sep 2025 09:46:54 +0000
Message-ID: <441161.patch.785e48c39e54@nixpkgs.nixlore.dev>
In-Reply-To: <441161@nixpkgs.nixlore.dev>
References: <441161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441161/commits/785e48c39e54833e63fbba9a365a8ffa4e3298df
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gitlab/runner/podman-runner/virtualization.nix     | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/gitlab/runner/podman-runner/virtualization.nix b/nixos/tests/gitlab/runner/podman-runner/virtualization.nix
index fcb281f3fea0..20b61294e830 100644
--- a/nixos/tests/gitlab/runner/podman-runner/virtualization.nix
+++ b/nixos/tests/gitlab/runner/podman-runner/virtualization.nix
@@ -1,5 +1,13 @@
-{ ... }:
+{ lib, ... }:
 {
+  virtualisation = {
+    diskSize = 50000;
+  };
+
+  virtualisation.docker = {
+    enable = lib.mkForce false;
+  };
+
   virtualisation.podman = {
     enable = true;
 
