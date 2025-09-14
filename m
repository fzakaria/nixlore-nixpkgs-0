From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] linkerd: remove unnecessary buildmode=pie
Date: Sun, 14 Sep 2025 17:56:08 +0000
Message-ID: <442965.patch.ca6a37f817e8@nixpkgs.nixlore.dev>
In-Reply-To: <442965@nixpkgs.nixlore.dev>
References: <442965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442965/commits/ca6a37f817e815f31445af2a373b7747e62f372e
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is no longer needed now that our go produces PIE by default
---
 pkgs/applications/networking/cluster/linkerd/generic.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/applications/networking/cluster/linkerd/generic.nix b/pkgs/applications/networking/cluster/linkerd/generic.nix
index ef5835bcd6db..20f07da27e2b 100644
--- a/pkgs/applications/networking/cluster/linkerd/generic.nix
+++ b/pkgs/applications/networking/cluster/linkerd/generic.nix
@@ -31,11 +31,6 @@ buildGoModule rec {
     env GOFLAGS="" go generate ./jaeger/static
     env GOFLAGS="" go generate ./multicluster/static
     env GOFLAGS="" go generate ./viz/static
-
-    # Necessary for building Musl
-    if [[ $NIX_HARDENING_ENABLE =~ "pie" ]]; then
-        export GOFLAGS="-buildmode=pie $GOFLAGS"
-    fi
   '';
 
   tags = [
