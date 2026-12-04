From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pangolin-cli: allow darwin local networking
Date: Fri, 04 Dec 2026 10:28:07 +0000
Message-ID: <597451.patch.7213b5bd5047@nixpkgs.nixlore.dev>
In-Reply-To: <597451@nixpkgs.nixlore.dev>
References: <597451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597451/commits/7213b5bd5047d0bb5bbd33c27a5a03a91a0c1de8
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pangolin-cli/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pa/pangolin-cli/package.nix b/pkgs/by-name/pa/pangolin-cli/package.nix
index 6fff7c0faad2..d49c5672ef09 100644
--- a/pkgs/by-name/pa/pangolin-cli/package.nix
+++ b/pkgs/by-name/pa/pangolin-cli/package.nix
@@ -47,6 +47,9 @@ buildGoModule (finalAttrs: {
 
   passthru.updateScript = nix-update-script { };
 
+  # needed to pass the test suite
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Pangolin CLI tool and VPN client";
     homepage = "https://github.com/fosrl/cli";
