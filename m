From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] tailscale: disable flaky test
Date: Sun, 27 Jul 2025 13:34:14 +0000
Message-ID: <428837.patch.6ee8b7003e28@nixpkgs.nixlore.dev>
In-Reply-To: <428837@nixpkgs.nixlore.dev>
References: <428837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428837/commits/6ee8b7003e289d2aba1c4df8c82c3490d1d1b585
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 428a14cb18a2630787da4d0395bc49230450ce28)
---
 pkgs/by-name/ta/tailscale/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index ccae652c2c6e..a706e85501e1 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -148,6 +148,9 @@ buildGoModule {
 
         # context deadline exceeded
         "TestPacketFilterFromNetmap"
+
+        # flaky: https://github.com/tailscale/tailscale/issues/15348
+        "TestSafeFuncHappyPath"
       ]
       ++ lib.optionals stdenv.hostPlatform.isDarwin [
         # syscall default route interface en0 differs from netstat
