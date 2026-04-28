From: "Francesco Zanini" <francesco@zanini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pv-migrate: remove extra v prefix from ldflags
Date: Tue, 28 Apr 2026 07:27:28 +0000
Message-ID: <514338.patch.2396ba189861@nixpkgs.nixlore.dev>
In-Reply-To: <514338@nixpkgs.nixlore.dev>
References: <514338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514338/commits/2396ba189861df244d4c53131fbd14cf14c83e31
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`main.version` and `main.commit` were set to `v${version}` via ldflags.
However, version 3+ of pv-migrate prepends `v` internally when resolving
Kubernetes helper images, producing `vv3.3.0` instead of `v3.3.0`. Drop
the hardcoded `v` prefix from the ldflags so the software receives a
bare version string and constructs the image tag correctly. This also
aligns the behavior with goreleaser.
---
 pkgs/by-name/pv/pv-migrate/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pv/pv-migrate/package.nix b/pkgs/by-name/pv/pv-migrate/package.nix
index 8747c7d7e7f2..931214bd64f3 100644
--- a/pkgs/by-name/pv/pv-migrate/package.nix
+++ b/pkgs/by-name/pv/pv-migrate/package.nix
@@ -24,8 +24,8 @@ buildGoModule (finalAttrs: {
   ldflags = [
     "-s"
     "-w"
-    "-X main.version=v${finalAttrs.version}"
-    "-X main.commit=v${finalAttrs.version}"
+    "-X main.version=${finalAttrs.version}"
+    "-X main.commit=${finalAttrs.version}"
     "-X main.date=1970-01-01-00:00:01"
   ];
 
