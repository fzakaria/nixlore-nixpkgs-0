From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netavark: revert 1.17.2 -> 2.0.0"
Date: Tue, 30 Jun 2026 11:34:49 +0000
Message-ID: <537016.patch.04cbd125326b@nixpkgs.nixlore.dev>
In-Reply-To: <537016@nixpkgs.nixlore.dev>
References: <537016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537016/commits/04cbd125326bad5943f8fbb4ef8ae5cb0a1e8811
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

netavark update must be done in sync with podman and buildah.

From netavark 2.0.0 release notes:

"""
This is major release with breaking changes. It is required for podman
6.0 and buildah 1.44 and only supported to be used with them together.
Packagers need to ensure they update the versions in sync.
"""

From podman 6.0.0 release notes:

"""
Due to breaking changes in this release, Podman v6.0.0 must be used
with Buildah v1.44.0, Skopeo v1.23, Netavark and Aardvark v2.0.0, and
configuration files from the container-libs repository's common/v0.68.0
release.
"""
---
 pkgs/by-name/ne/netavark/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/netavark/package.nix b/pkgs/by-name/ne/netavark/package.nix
index 21ab26755886..cdccae339838 100644
--- a/pkgs/by-name/ne/netavark/package.nix
+++ b/pkgs/by-name/ne/netavark/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "netavark";
-  version = "2.0.0";
+  version = "1.17.2";
 
   src = fetchFromGitHub {
     owner = "containers";
     repo = "netavark";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-hMtYAG1OnnK1xECp8yiGEtgrWWnVfywLokOw6fzKEjw=";
+    hash = "sha256-FdJNcHYK6Jc1dNqcUr5Ne8dv1dzlHRhcjoldiihrov8=";
   };
 
-  cargoHash = "sha256-oVIOS0bzvT6FW43TJ/p0PZO/cjskzljhyxqeM0aSCCo=";
+  cargoHash = "sha256-wp/1lWc3OfNQt74m8DtpuFO/Mf07+M7numq2FMEkeGo=";
 
   nativeBuildInputs = [
     installShellFiles
