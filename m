From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] tailscale: skip one more flaky test
Date: Sun, 27 Jul 2025 13:34:09 +0000
Message-ID: <428837.patch.76b696bb84dc@nixpkgs.nixlore.dev>
In-Reply-To: <428837@nixpkgs.nixlore.dev>
References: <428837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428837/commits/76b696bb84dcc26e3d8b0c68ce99f5de97fe5e57
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 679fc06cb8aa46ed82f0e190c074f12a8116c86a)
---
 pkgs/by-name/ta/tailscale/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index 803e5ed9c139..7a04ed351ebf 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -137,6 +137,9 @@ buildGoModule {
 
         # flaky: https://github.com/tailscale/tailscale/issues/7030
         "TestConcurrent"
+
+        # flaky: https://github.com/tailscale/tailscale/issues/11762
+        "TestTwoDevicePing"
       ]
       ++ lib.optionals stdenv.hostPlatform.isDarwin [
         # syscall default route interface en0 differs from netstat
