From: "Boris Nagaev" <bnagaev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sing-box: set CGO_ENABLED=0
Date: Sun, 18 Jan 2026 06:05:02 +0000
Message-ID: <481234.patch.a7a0d01a8f17@nixpkgs.nixlore.dev>
In-Reply-To: <481234@nixpkgs.nixlore.dev>
References: <481234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481234/commits/a7a0d01a8f174bc1843281f02b4286a3731218e8
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream publishes static binaries:
https://github.com/SagerNet/sing-box/releases/
---
 pkgs/by-name/si/sing-box/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/si/sing-box/package.nix b/pkgs/by-name/si/sing-box/package.nix
index 82e534956bb8..1be5785ab847 100644
--- a/pkgs/by-name/si/sing-box/package.nix
+++ b/pkgs/by-name/si/sing-box/package.nix
@@ -36,6 +36,8 @@ buildGoModule (finalAttrs: {
     "cmd/sing-box"
   ];
 
+  env.CGO_ENABLED = 0;
+
   nativeBuildInputs = [ installShellFiles ];
 
   ldflags = [
