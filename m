From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailscale: disable failing tests
Date: Wed, 10 Sep 2025 10:31:07 +0000
Message-ID: <441734.patch.922fd434c22a@nixpkgs.nixlore.dev>
In-Reply-To: <441734@nixpkgs.nixlore.dev>
References: <441734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441734/commits/922fd434c22a9ef2ccb8a894ae3715960ced8ff3
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tailscale/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index e3533687a464..27b9b3148ad8 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -152,6 +152,11 @@ buildGoModule (finalAttrs: {
 
         # Fails because we vendor dependencies
         "TestLicenseHeaders"
+
+        # seek /proc/net/tcp: illegal seek
+        "TestGetList"
+        "TestIgnoreLocallyBoundPorts"
+        "TestPoller"
       ]
       ++ lib.optionals stdenv.hostPlatform.isDarwin [
         # syscall default route interface en0 differs from netstat
