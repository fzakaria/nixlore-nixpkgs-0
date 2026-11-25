From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] k3s: fix build with system libs
Date: Wed, 25 Nov 2026 05:03:26 +0000
Message-ID: <592823.patch.953516948591@nixpkgs.nixlore.dev>
In-Reply-To: <592823@nixpkgs.nixlore.dev>
References: <592823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592823/commits/9535169485913b6f9e84abea8ee533b669a15d6c
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/applications/networking/cluster/k3s/builder.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/cluster/k3s/builder.nix b/pkgs/applications/networking/cluster/k3s/builder.nix
index 9ca056a19d54..269a668ff765 100644
--- a/pkgs/applications/networking/cluster/k3s/builder.nix
+++ b/pkgs/applications/networking/cluster/k3s/builder.nix
@@ -307,6 +307,7 @@ let
       buildInputs = [
         libseccomp
         sqlite.dev
+        zstd
       ];
 
       subPackages = [ "cmd/server" ];
