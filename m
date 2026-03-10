From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Tue, 10 Mar 2026 08:29:05 +0000
Message-ID: <494583.c4029575123@nixpkgs.nixlore.dev>
In-Reply-To: <494583@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-4029575123
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, looks like Ceph has some hard-coded defaults for UADK:

https://github.com/ceph/ceph/blob/69f84cc2651aa259a15bc192ddaabd3baba07489/CMakeLists.txt#L391-L398

Basically it is pulled in by default on *aarch64*, but not on other platforms.
I'm tempted to just disable it explicitly on all platforms.
Let's [see if my tiny *aarch64* builder can manage to build it](https://hydra.cloud.bsocat.net/build/952232) (there's also [the *x86_64-linux* version](https://hydra.cloud.bsocat.net/build/952233) of course).

patch I'm testing
```patch
commit 6d363df772862cd08b157466baab1c71912ac298
Author: benaryorg <binary@benary.org>
Date:   2026-03-10 08:31:42 +0000

    fixup! ceph: 19.2.3 -> 20.2.0
    
    Signed-off-by: benaryorg <binary@benary.org>

diff --git a/pkgs/by-name/ce/ceph/ceph.nix b/pkgs/by-name/ce/ceph/ceph.nix
index 89e1e6db0131..2a975777085f 100644
--- a/pkgs/by-name/ce/ceph/ceph.nix
+++ b/pkgs/by-name/ce/ceph/ceph.nix
@@ -320,6 +320,11 @@ stdenv.mkDerivation {
     #     https://github.com/NixOS/nixpkgs/pull/344993#issuecomment-2391046329
     "-DCEPHADM_BUNDLED_DEPENDENCIES=none"
 
+    # Upstream enables UADK by default on aarch64, but not other platforms.
+    # This causes issues when it tries to fetch the repository on aarch64.
+    # We disable this by default on all platforms, with future PRs adding proper with<Pkg> flags.
+    "-DWITH_UADK:BOOL=OFF"
+
     # TODO breaks with sandbox, tries to download stuff with npm
     "-DWITH_MGR_DASHBOARD_FRONTEND:BOOL=OFF"
     # WITH_XFS has been set default ON from Ceph 16, keeping it optional in nixpkgs for now
```
