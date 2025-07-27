From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] tailscale: disable timeout taildrop tests
Date: Sun, 27 Jul 2025 13:34:10 +0000
Message-ID: <428837.patch.de2dbdcebbeb@nixpkgs.nixlore.dev>
In-Reply-To: <428837@nixpkgs.nixlore.dev>
References: <428837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428837/commits/de2dbdcebbeb8e3bd0e7a4a4f028c3d57fb94284
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4b78b9bee5031af00396643018feb2d2b9045c31)
---
 pkgs/by-name/ta/tailscale/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index 7a04ed351ebf..77b87dd527f4 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -140,6 +140,10 @@ buildGoModule {
 
         # flaky: https://github.com/tailscale/tailscale/issues/11762
         "TestTwoDevicePing"
+
+        # timeout 10m
+        "TestTaildropIntegration"
+        "TestTaildropIntegration_Fresh"
       ]
       ++ lib.optionals stdenv.hostPlatform.isDarwin [
         # syscall default route interface en0 differs from netstat
