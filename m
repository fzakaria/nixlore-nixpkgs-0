From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tailscale: backport fix for compositedav goroutine leak
Date: Wed, 04 Nov 2026 00:22:57 +0000
Message-ID: <582917.patch.5864dc32ad37@nixpkgs.nixlore.dev>
In-Reply-To: <582917@nixpkgs.nixlore.dev>
References: <582917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582917/commits/5864dc32ad37ca890eab8750b407c896562f25ed
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

StatCache started each ttlcache cleanup goroutine with "go cache.Start()",
and Stop is a no-op on a cache whose Start has not run yet. Stopping too
early leaked the goroutine and made the go-drive tests flaky under load.
Apply https://github.com/tailscale/tailscale/pull/21906, which drops the
cleanup goroutines.

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 64dfa3d0b806903a1370050ba98d62c785520f99)
---
 pkgs/by-name/ta/tailscale/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index 91693e239a6d..3bb71bca9c37 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -50,6 +50,12 @@ buildGo127Module (finalAttrs: {
       url = "https://github.com/tailscale/tailscale/commit/ebbf2d1980466043b3a9a41cbd6d7e50ab2da02b.patch?full_index=1";
       hash = "sha256-W5gdLkK+Es5boZ83psjGo4ELUWc/Y+uidVLDnNFvYIs=";
     })
+    # drive/driveimpl/compositedav: don't run ttlcache cleanup goroutines
+    # https://github.com/tailscale/tailscale/pull/21906
+    (fetchpatch2 {
+      url = "https://github.com/tailscale/tailscale/commit/a6cffd0a6d11ef8aa3a0ca0ddc15879d0845605d.patch?full_index=1";
+      hash = "sha256-wzWVZQvH28cbmUxoXq4Qq4xD6eR/YgNbCTrySKQ2UDg=";
+    })
   ];
 
   vendorHash = "sha256-RvaouD88naVNOPJBVcqMaAn+ovjXI4g83ShCdRiR5/Q=";
