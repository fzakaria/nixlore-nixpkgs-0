From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] k3s: enable structuredAttrs for k3s-{cni-plugins,containerd,bin}
Date: Sat, 28 Nov 2026 22:48:51 +0000
Message-ID: <594764.patch.309d927c242f@nixpkgs.nixlore.dev>
In-Reply-To: <594764@nixpkgs.nixlore.dev>
References: <594764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594764/commits/309d927c242f27250b13fb5f26555eb004f11cbe
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/k3s/builder.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/networking/cluster/k3s/builder.nix b/pkgs/applications/networking/cluster/k3s/builder.nix
index 9ca056a19d54..3508e78453e4 100644
--- a/pkgs/applications/networking/cluster/k3s/builder.nix
+++ b/pkgs/applications/networking/cluster/k3s/builder.nix
@@ -215,6 +215,8 @@ let
       version = k3sCNIVersion;
       vendorHash = null;
 
+      __structuredAttrs = true;
+
       subPackages = [ "." ];
 
       src = fetchFromGitHub {
@@ -300,6 +302,8 @@ let
       pname = "k3s-bin";
       version = k3sVersion;
 
+      __structuredAttrs = true;
+
       src = k3sRepo;
       vendorHash = k3sVendorHash;
 
@@ -360,6 +364,7 @@ let
     (buildGoModule {
       pname = "k3s-containerd";
       version = containerdVersion;
+      __structuredAttrs = true;
       src = fetchFromGitHub {
         owner = "k3s-io";
         repo = "containerd";
