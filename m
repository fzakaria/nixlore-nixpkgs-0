From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox: relax disallowedRequisites to disallowedReferences to fix cuda build
Date: Fri, 31 Oct 2025 23:41:53 +0000
Message-ID: <457391.patch.cd7510e4de16@nixpkgs.nixlore.dev>
In-Reply-To: <457391@nixpkgs.nixlore.dev>
References: <457391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457391/commits/cd7510e4de167e9f788b41b378bcf5f131ba7cc4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When cudaSupport is enabled, cudaPackages.cuda_nvcc becomes a transitive
dependency of firefox.
It adds backendStdenv.cc to its propagatedBuildInputs which violates
firefox's disallowedRequisites policy.
This breaks firefox when cudaSupport is enabled.

I propose to relax the disallowedRequisites assertion and simply migrate
to disallowedReferences which ensures that stdenv.cc is not a direct
dependency of firefox.
---
 pkgs/applications/networking/browsers/firefox/wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index c144a5076e75..37d3e59dce50 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -560,7 +560,7 @@ let
         unwrapped = browser;
       };
 
-      disallowedRequisites = [ stdenv.cc ];
+      disallowedReferences = [ stdenv.cc ];
       meta = browser.meta // {
         inherit (browser.meta) description;
         mainProgram = launcherName;
