From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pretix: backport security fixes from 2026.7.4
Date: Tue, 10 Nov 2026 17:21:36 +0000
Message-ID: <586266.patch.c9d0bd0b5148@nixpkgs.nixlore.dev>
In-Reply-To: <586266@nixpkgs.nixlore.dev>
References: <586266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586266/commits/c9d0bd0b5148556e70a928869cba35f1aa2a68a9
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/advisories/GHSA-p3m5-qw33-fgwv

Fixes: CVE-2026-125744
---
 pkgs/by-name/pr/pretix/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/pr/pretix/package.nix b/pkgs/by-name/pr/pretix/package.nix
index 04dd7d2f63d8..2e38f1c47957 100644
--- a/pkgs/by-name/pr/pretix/package.nix
+++ b/pkgs/by-name/pr/pretix/package.nix
@@ -134,6 +134,11 @@ python.pkgs.buildPythonApplication rec {
       url = "https://github.com/pretix/pretix/commit/eabfe9c2fab6ad61a8325d6a766324830fce43b6.patch";
       hash = "sha256-YXetX9/kwV6qEbRjwqz5VPPkZWPaWESwpXcrdRC6MhA=";
     })
+    (fetchpatch {
+      name = "CVE-2026-125744.patch";
+      url = "https://github.com/pretix/pretix/commit/cf48fd3a77380df8da42d6d504904f48a7fbf38a.patch";
+      hash = "sha256-OxpBuEMwhcEjksDx5oEYgX51pHX1XQfNs8elUoKJW2o=";
+    })
   ];
 
   pythonRelaxDeps = [
