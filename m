From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] prometheus: Add STACKIT service discovery
Date: Wed, 07 Jan 2026 12:42:17 +0000
Message-ID: <477728.patch.d423ba9990da@nixpkgs.nixlore.dev>
In-Reply-To: <477728@nixpkgs.nixlore.dev>
References: <477728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477728/commits/d423ba9990da5fb015ce796ee61b9958030eea86
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pr/prometheus/package.nix b/pkgs/by-name/pr/prometheus/package.nix
index 082dfcc2e044..0018ed929d5f 100644
--- a/pkgs/by-name/pr/prometheus/package.nix
+++ b/pkgs/by-name/pr/prometheus/package.nix
@@ -24,6 +24,7 @@
   enableOVHCloud ? true,
   enablePuppetDB ? true,
   enableScaleway ? true,
+  enableSTACKIT ? true,
   enableTriton ? true,
   enableUyuni ? true,
   enableVultr ? true,
@@ -127,6 +128,7 @@ buildGoModule (finalAttrs: {
     ${lib.optionalString enableOVHCloud "echo - github.com/prometheus/prometheus/discovery/ovhcloud"}
     ${lib.optionalString enablePuppetDB "echo - github.com/prometheus/prometheus/discovery/puppetdb"}
     ${lib.optionalString enableScaleway "echo - github.com/prometheus/prometheus/discovery/scaleway"}
+    ${lib.optionalString enableSTACKIT "echo - github.com/prometheus/prometheus/discovery/stackit"}
     ${lib.optionalString enableTriton "echo - github.com/prometheus/prometheus/discovery/triton"}
     ${lib.optionalString enableUyuni "echo - github.com/prometheus/prometheus/discovery/uyuni"}
     ${lib.optionalString enableVultr "echo - github.com/prometheus/prometheus/discovery/vultr"}
