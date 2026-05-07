From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azurehound: skip flaky TestBatch
Date: Thu, 07 May 2026 05:53:24 +0000
Message-ID: <517547.patch.b5fae34d3c42@nixpkgs.nixlore.dev>
In-Reply-To: <517547@nixpkgs.nixlore.dev>
References: <517547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517547/commits/b5fae34d3c422c85dbde6fba8294379cdc2347e2
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azurehound/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/az/azurehound/package.nix b/pkgs/by-name/az/azurehound/package.nix
index 18e8f0de0bc4..ab84c1aefac3 100644
--- a/pkgs/by-name/az/azurehound/package.nix
+++ b/pkgs/by-name/az/azurehound/package.nix
@@ -27,6 +27,9 @@ buildGoModule (finalAttrs: {
     "-X=github.com/bloodhoundad/azurehound/v2/constants.Version=${finalAttrs.version}"
   ];
 
+  # flaky: races a 5ms sleep against a 5ms batch timeout
+  checkFlags = [ "-skip=^TestBatch$" ];
+
   doInstallCheck = true;
 
   meta = {
