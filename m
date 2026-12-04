From: "Giel van Schijndel" <giel@mortis.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cuda/nccl: hash change to accomodate new release tag
Date: Fri, 04 Dec 2026 08:05:07 +0000
Message-ID: <597397.patch.0887f2ea51a4@nixpkgs.nixlore.dev>
In-Reply-To: <597397@nixpkgs.nixlore.dev>
References: <597397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597397/commits/0887f2ea51a430d54a3c4eb5b9b1ff1ac18705cf
X-GitHub-Login: muggenhor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous hash was the result of obtaining this `git describe` output
`nccl4py-v0.7.0rc1-16` in `.git_archival.txt`. In between the addition
of this tag and now however a new tag has been added to the intervening
window of 16 commits, resulting in: `nccl4py-v0.7.0-6`.
---
 pkgs/development/cuda-modules/packages/nccl.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/packages/nccl.nix b/pkgs/development/cuda-modules/packages/nccl.nix
index 1eb190a74720..8c7edee37a19 100644
--- a/pkgs/development/cuda-modules/packages/nccl.nix
+++ b/pkgs/development/cuda-modules/packages/nccl.nix
@@ -70,7 +70,7 @@ backendStdenv.mkDerivation (finalAttrs: {
     repo = "nccl";
     tag = "v${finalAttrs.version}";
     hash = getAttr finalAttrs.version {
-      "2.32.7-1" = "sha256-MlUF8m2yBTGcfq0t6Fd5W3rpsmQNC38EXctdfY/eVYs=";
+      "2.32.7-1" = "sha256-KOZdtcINYsXe25MW22hYAVpSZ22OXI8qTeEddUTCrZ0=";
       "2.28.7-1" = "sha256-NM19OiBBGmv3cGoVoRLKSh9Y59hiDoei9NIrRnTqWeA=";
       "2.26.6-1" = "sha256-vkWMGXCy+dIpYCecdafmOAGlnfRxIQ5Y2ZQuMjinraI=";
       "2.25.1-1" = "sha256-3snh0xdL9I5BYqdbqdl+noizJoI38mZRVOJChgEE1I8=";
