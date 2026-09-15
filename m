From: "rorosen" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] k3s_1_33: mark as vulnerable due to EOL
Date: Tue, 15 Sep 2026 20:38:41 +0000
Message-ID: <563699.patch.dffd1008156c@nixpkgs.nixlore.dev>
In-Reply-To: <563699@nixpkgs.nixlore.dev>
References: <563699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563699/commits/dffd1008156cb1adf8919cc49dafdc89b3c57c3e
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EOL on 2026-06-28

Not-cherry-picked-because: Package is removed on unstable
---
 pkgs/applications/networking/cluster/k3s/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/k3s/default.nix b/pkgs/applications/networking/cluster/k3s/default.nix
index fafe11745677..378edac6db29 100644
--- a/pkgs/applications/networking/cluster/k3s/default.nix
+++ b/pkgs/applications/networking/cluster/k3s/default.nix
@@ -12,7 +12,9 @@ let
   extraArgs = removeAttrs args [ "callPackage" ];
 in
 {
-  k3s_1_33 = common (import ./1_33/versions.nix) extraArgs;
+  k3s_1_33 = (common (import ./1_33/versions.nix) extraArgs).overrideAttrs {
+    meta.knownVulnerabilities = [ "k3s_1_33 has reached end-of-life on 2026-06-28" ];
+  };
 
   k3s_1_34 = (common (import ./1_34/versions.nix) extraArgs).overrideAttrs {
     patches = [ ./go_runc_require.patch ];
