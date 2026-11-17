From: "Shogo Takata" <shogo-takata@st.go.tuat.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/27] proton-drive-cli: fix Bun vendoring across platforms
Date: Tue, 17 Nov 2026 13:04:25 +0000
Message-ID: <589506.patch.fa824d5a9dc3@nixpkgs.nixlore.dev>
In-Reply-To: <589506@nixpkgs.nixlore.dev>
References: <589506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589506/commits/fa824d5a9dc309f363258bc50a0b4531b4b066ef
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install dependencies for every CPU, operating system and libc so the
vendored dependency tree is independent of the build platform.

Assisted-By: pi (gpt-6.1-sol)
---
 pkgs/by-name/pr/proton-drive-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/proton-drive-cli/package.nix b/pkgs/by-name/pr/proton-drive-cli/package.nix
index f122d621f205..b26723734d25 100644
--- a/pkgs/by-name/pr/proton-drive-cli/package.nix
+++ b/pkgs/by-name/pr/proton-drive-cli/package.nix
@@ -104,7 +104,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
         # so the output does not depend on the build directory.
         bun install --force --no-progress --production \
                     --frozen-lockfile --ignore-scripts \
-                    --os="*" --cpu="*" --linker=isolated
+                    --os="*" --cpu="*" --libc="*" --linker=isolated
         runHook postBuild
       '';
       installPhase = ''
