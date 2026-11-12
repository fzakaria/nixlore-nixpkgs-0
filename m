From: "Tristin Stagg" <tristinstagg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] starsector: 0.98a-RC8 -> 0.98.5a-RC7
Date: Thu, 12 Nov 2026 19:52:42 +0000
Message-ID: <587337.patch.9a0117be6d82@nixpkgs.nixlore.dev>
In-Reply-To: <587337@nixpkgs.nixlore.dev>
References: <587337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587337/commits/9a0117be6d82840a14cc9a1f8942aa942d69e119
X-GitHub-Login: twstagg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream released 0.98.5a on 2026-11-11 and has since shipped hotfixes,
most recently RC7, so this goes straight to RC7 rather than the
superseded RC4. The archive layout and the launcher script are unchanged:
jre_linux and starfarer.api.zip are still shipped and still removed,
starsector.sh is byte-identical between RC4 and RC7, every postPatch
substitution still matches, and the bundled JRE is still 17, so openjdk17
remains correct. RC7 differs from RC4 only in data and jar content.

The package's updateScript scrapes fractalsoftworks.com/preorder/ for the
version, but that host answers 403 (Cloudflare) to curl now, so the scrape
comes back empty and the script aborts under `set -eou pipefail` before
update-source-version runs. Hence a manual bump; r-ryantm has filed no PR
for this package since 2025-04-07.

Assisted-by: pi:Qwen3.8-Flash-Yamz
---
 pkgs/by-name/st/starsector/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/starsector/package.nix b/pkgs/by-name/st/starsector/package.nix
index 0d2cde228e2e..65a573439534 100644
--- a/pkgs/by-name/st/starsector/package.nix
+++ b/pkgs/by-name/st/starsector/package.nix
@@ -17,11 +17,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "starsector";
-  version = "0.98a-RC8";
+  version = "0.98.5a-RC7";
 
   src = fetchzip {
     url = "https://f005.backblazeb2.com/file/fractalsoftworks/release/starsector_linux-${version}.zip";
-    sha256 = "sha256-W/6QpgKbUJC+jWOlAOEEGStee5KJuLi020kRtPQXK3U=";
+    sha256 = "sha256-O2tKd1hOMsfHdk1spn33X7WZl2YiHupKXQQhVInH8n4=";
   };
 
   nativeBuildInputs = [
