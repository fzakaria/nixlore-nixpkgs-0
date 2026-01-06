From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] k3s_1_31: mark as broken and add additional builder attributes
Date: Tue, 06 Jan 2026 10:58:45 +0000
Message-ID: <477410.patch.94d30d89aaf5@nixpkgs.nixlore.dev>
In-Reply-To: <477410@nixpkgs.nixlore.dev>
References: <477410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477410/commits/94d30d89aaf528519a5dd6ffd2614d273b36e2f9
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although `k3s_1_31` is EOL, we need to update its `version.nix` with
values that the k3s builder requires to avoid evaluation errors. The
`helmJobVersion` variable is not available for `k3s_1_31`, so an empty
string is used.

The package still builds but is marked as broken as it has limited
functionality due to missing version data.

Additionally, the version check hook is removed for this package, as the
builder does not provide version information for legacy k3s packages
anymore.

Not-cherry-picked-because: Package is EOL and removed from unstable.
---
 pkgs/applications/networking/cluster/k3s/1_31/versions.nix | 6 ++++++
 pkgs/applications/networking/cluster/k3s/default.nix       | 4 ++++
 2 files changed, 10 insertions(+)

diff --git a/pkgs/applications/networking/cluster/k3s/1_31/versions.nix b/pkgs/applications/networking/cluster/k3s/1_31/versions.nix
index 211e796b63d1..00ba4d9c0c81 100644
--- a/pkgs/applications/networking/cluster/k3s/1_31/versions.nix
+++ b/pkgs/applications/networking/cluster/k3s/1_31/versions.nix
@@ -11,5 +11,11 @@
   k3sCNISha256 = "04xig5spp81l81781ixmk99ghiz8lk0p16zhcbja5mslfdjmc7vg";
   containerdVersion = "2.1.5-k3s1.32";
   containerdSha256 = "1fzld9q0ycfg9b3054qg70mif1p6i7xqikcbabrmxapk81fy83kn";
+  containerdPackage = "github.com/k3s-io/containerd/v2";
   criCtlVersion = "1.31.0-k3s2";
+  flannelVersion = "v0.27.4";
+  flannelPluginVersion = "v1.8.0-flannel1";
+  kubeRouterVersion = "v2.6.1-k3s3";
+  criDockerdVersion = "v0.3.19-k3s2.31";
+  helmJobVersion = "";
 }
diff --git a/pkgs/applications/networking/cluster/k3s/default.nix b/pkgs/applications/networking/cluster/k3s/default.nix
index ab5c98789566..2deda563608e 100644
--- a/pkgs/applications/networking/cluster/k3s/default.nix
+++ b/pkgs/applications/networking/cluster/k3s/default.nix
@@ -23,6 +23,10 @@ in
       }
     ) extraArgs).overrideAttrs
       {
+        # versionCheckHook fails with updated k3s builder
+        nativeInstallCheckInputs = [ ];
+        # limited functionality due to missing version data
+        meta.broken = true;
         meta.knownVulnerabilities = [ "k3s_1_31 has reached end-of-life on 2025-11-11" ];
       };
 
