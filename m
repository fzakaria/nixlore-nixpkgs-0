From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] riseup-vpn: drop leaveDotGit
Date: Sun, 06 Dec 2026 01:24:46 +0000
Message-ID: <598159.patch.3e6051b4585e@nixpkgs.nixlore.dev>
In-Reply-To: <598159@nixpkgs.nixlore.dev>
References: <598159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598159/commits/3e6051b4585ed3a01239d31b9830b48006e9da0d
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that riseup-vpn doesn't need to build a release tarball, it also
doesn't need the .git directory to continue to exist after the source
has been downloaded, so remove `leaveDotGit = true`.

This is likely the cause of the hash mismatch reported in #471498:
making the .git directories deterministic is difficult.

Sadly we still need to force fetchgit to be used rather than the quicker
fetchzip: the upstream website has an anti-bot interstitial that
prevents downloading the source code using the GitLab API.

(cherry picked from commit 2fcfef77c0c54731a37a1624953f45d41deec883)
---
 pkgs/by-name/ri/riseup-vpn/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ri/riseup-vpn/package.nix b/pkgs/by-name/ri/riseup-vpn/package.nix
index 466114b532c2..db98d597d5d1 100644
--- a/pkgs/by-name/ri/riseup-vpn/package.nix
+++ b/pkgs/by-name/ri/riseup-vpn/package.nix
@@ -28,8 +28,10 @@ buildGoModule (finalAttrs: {
     owner = "leap";
     repo = "bitmask-vpn";
     rev = "8b3ac473f64b6de0262fbf945ff25af8029134f1";
-    leaveDotGit = true;
-    hash = "sha256-XUgCVHnTLZXFU+r0s1yuYryWNBJRgQrFlf3g1iRrLWs=";
+    # Upstream renders an interstitial page if we attempt to fetch a source
+    # tarball, but using Git to get the source works.
+    forceFetchGit = true;
+    hash = "sha256-mdkkHA0Rj5ajtE0rJTNjLPIJLQJbrqoKS/uzL5Nq1Qw=";
   };
   vendorHash = null;
 
