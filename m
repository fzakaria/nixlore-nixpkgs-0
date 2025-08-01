From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] etcd_3_5: darwin network workaround
Date: Fri, 01 Aug 2025 17:31:51 +0000
Message-ID: <430176.patch.65cbe525f06e@nixpkgs.nixlore.dev>
In-Reply-To: <430176@nixpkgs.nixlore.dev>
References: <430176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430176/commits/65cbe525f06efa1d5d92189b19f0b9bb83d775a2
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/etcd/3_5/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/etcd/3_5/default.nix b/pkgs/servers/etcd/3_5/default.nix
index 09b285a29e15..a27c33e2622a 100644
--- a/pkgs/servers/etcd/3_5/default.nix
+++ b/pkgs/servers/etcd/3_5/default.nix
@@ -43,6 +43,8 @@ let
       version
       ;
 
+    __darwinAllowLocalNetworking = true;
+
     vendorHash = etcdServerVendorHash;
 
     modRoot = "./server";
