From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chatgpt: prefer host desktop integration tools
Date: Tue, 13 Oct 2026 16:11:40 +0000
Message-ID: <573641.patch.d76e4a10a8f0@nixpkgs.nixlore.dev>
In-Reply-To: <573641@nixpkgs.nixlore.dev>
References: <573641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573641/commits/d76e4a10a8f0a379f3e1be417e1bfcfe4b976ae7
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep lsb_release and xdg-utils as PATH fallbacks so caller desktop helpers can take precedence.

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/ch/chatgpt/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/chatgpt/package.nix b/pkgs/by-name/ch/chatgpt/package.nix
index adb41649dc17..9994755aafd4 100644
--- a/pkgs/by-name/ch/chatgpt/package.nix
+++ b/pkgs/by-name/ch/chatgpt/package.nix
@@ -225,9 +225,13 @@ stdenv.mkDerivation (finalAttrs: {
           bubblewrap
           coreutils
           gitMinimal
-          lsb-release
           nodejs-slim
           nodejs-slim.npm
+        ]
+      } \
+      --suffix PATH : ${
+        lib.makeBinPath [
+          lsb-release
           xdg-utils
         ]
       } \
