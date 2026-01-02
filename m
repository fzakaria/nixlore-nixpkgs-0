From: "Boris Nagaev" <bnagaev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lnd: set CGO_ENABLED=0
Date: Fri, 02 Jan 2026 20:26:42 +0000
Message-ID: <476358.patch.bcc9cf01560c@nixpkgs.nixlore.dev>
In-Reply-To: <476358@nixpkgs.nixlore.dev>
References: <476358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476358/commits/bcc9cf01560ce6f6a3751e825d46a36e6ef493f0
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sync it with how upstream is built for release:
https://github.com/lightningnetwork/lnd/blob/v0.20.0-beta/scripts/release.sh#L208
---
 pkgs/by-name/ln/lnd/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ln/lnd/package.nix b/pkgs/by-name/ln/lnd/package.nix
index 542d45953978..0f40bc8f967f 100644
--- a/pkgs/by-name/ln/lnd/package.nix
+++ b/pkgs/by-name/ln/lnd/package.nix
@@ -39,6 +39,8 @@ buildGoModule rec {
     "cmd/lnd"
   ];
 
+  env.CGO_ENABLED = 0;
+
   inherit tags;
 
   meta = {
