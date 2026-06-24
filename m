From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@cachix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perl-packages.Test2-Harness: skip flaky t/integration/times.t
Date: Wed, 24 Jun 2026 16:41:32 +0000
Message-ID: <535007.patch.89f2a4ba9edd@nixpkgs.nixlore.dev>
In-Reply-To: <535007@nixpkgs.nixlore.dev>
References: <535007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535007/commits/89f2a4ba9edd23e4df94800d8d86bdbdc2b893bf
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

t/integration/times.t asserts on wall/CPU-time ratios and fails under heavy
parallel build load; drop just that one test so the rest of the suite still
runs.

Assisted-by: Claude Code (Claude Opus 4.8)
---
 pkgs/top-level/perl-packages.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 453a50f5091f..6d6ccf76b5c5 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -33409,6 +33409,9 @@ with self;
     checkPhase = ''
       patchShebangs ./t ./scripts/yath
       export AUTOMATED_TESTING=1
+      # t/integration/times.t asserts on wall/CPU timing ratios and is flaky
+      # under heavy parallel build load; drop it so the rest of the suite runs.
+      rm -f t/integration/times.t
       ./scripts/yath test -j $NIX_BUILD_CORES
     '';
 
