From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/57] nixos/tests/systemd: pkgs.systemd -> nodes.machine.systemd.package
Date: Fri, 27 Feb 2026 00:19:28 +0000
Message-ID: <494525.patch.e0e1338ba48c@nixpkgs.nixlore.dev>
In-Reply-To: <494525@nixpkgs.nixlore.dev>
References: <494525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494525/commits/e0e1338ba48c7d2f64a61eb59daa06a0b78915f3
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it easier to tests changes from staging without having to
rebuild the whole world and instead just supplying a new systemd package
via the module system.
---
 nixos/tests/systemd.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/systemd.nix b/nixos/tests/systemd.nix
index f0bbdef76c61..98cc88a0326f 100644
--- a/nixos/tests/systemd.nix
+++ b/nixos/tests/systemd.nix
@@ -109,10 +109,10 @@
       machine.wait_for_unit("first-boot-complete.target")
 
       machine.succeed(
-        "journalctl --system -o cat --grep 'systemd ${lib.escapeRegex pkgs.systemd.version} running'"
+        "journalctl --system -o cat --grep 'systemd ${lib.escapeRegex nodes.machine.systemd.package.version} running'"
       )
 
-      assert "systemd ${lib.versions.major pkgs.systemd.version} (${pkgs.systemd.version})" in machine.succeed(
+      assert "systemd ${lib.versions.major nodes.machine.systemd.package.version} (${nodes.machine.systemd.package.version})" in machine.succeed(
         "systemctl --version"
       )
 
