From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages.prebuild-install: mark as potentially vulnerable
Date: Mon, 15 Dec 2025 03:29:07 +0000
Message-ID: <470915.patch.79933dba8562@nixpkgs.nixlore.dev>
In-Reply-To: <470915@nixpkgs.nixlore.dev>
References: <470915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470915/commits/79933dba85620d6acb044a61b91dd14766d51ca6
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package might be vulnerable to CVE-2025-59343 due to its dependency
on an old version of tar-fs.

I don't know if this CVE can be exploited with prebuild-install,
but better safe than sorry here.

Not-cherry-picked-because: Package was dropped on master (#470892)
---
 pkgs/development/node-packages/overrides.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
index b397fa1604c4..980aa91dafca 100644
--- a/pkgs/development/node-packages/overrides.nix
+++ b/pkgs/development/node-packages/overrides.nix
@@ -94,6 +94,12 @@ final: prev: {
       '';
   };
 
+  prebuild-install = prev.prebuild-install.override {
+    meta.knownVulnerabilities = [
+      "prebuild-install might be vulnerable to CVE-2025-59343 due to a dependency on an old version of tar-fs."
+    ];
+  };
+
   pulp = prev.pulp.override {
     # tries to install purescript
     npmFlags = toString [ "--ignore-scripts" ];
