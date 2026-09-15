From: "rorosen" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rke2_1_33: mark as vulnerable due to EOL
Date: Tue, 15 Sep 2026 22:21:31 +0000
Message-ID: <563729.patch.4ce67e9dabbe@nixpkgs.nixlore.dev>
In-Reply-To: <563729@nixpkgs.nixlore.dev>
References: <563729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563729/commits/4ce67e9dabbe7d4ba5f00ecc0a66a53eb3a0070d
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EOL on 2026-06-28

Not-cherry-picked-because: Package is removed on unstable
---
 pkgs/applications/networking/cluster/rke2/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/rke2/default.nix b/pkgs/applications/networking/cluster/rke2/default.nix
index a76456652e5d..3c18bf06b6d8 100644
--- a/pkgs/applications/networking/cluster/rke2/default.nix
+++ b/pkgs/applications/networking/cluster/rke2/default.nix
@@ -5,7 +5,9 @@ let
   extraArgs = removeAttrs args [ "callPackage" ];
 in
 rec {
-  rke2_1_33 = common (import ./1_33/versions.nix) extraArgs;
+  rke2_1_33 = (common (import ./1_33/versions.nix) extraArgs).overrideAttrs {
+    meta.knownVulnerabilities = [ "rke2_1_33 has reached end-of-life on 2026-06-28" ];
+  };
 
   rke2_1_34 = common (import ./1_34/versions.nix) extraArgs;
 
