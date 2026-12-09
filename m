From: "Tristin Stagg" <tristinstagg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] starsector: 0.98.5a-RC7 -> 0.98.5a-RC9
Date: Wed, 09 Dec 2026 15:32:53 +0000
Message-ID: <599882.patch.8254d71b6c99@nixpkgs.nixlore.dev>
In-Reply-To: <599882@nixpkgs.nixlore.dev>
References: <599882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599882/commits/8254d71b6c9920621d6a395e7f119bfc8e3ad1b5
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps starsector to 0.98.5a-RC9, the current release candidate.

0.98.5a finished the Sindrian Diktat storyline and added Survival Mode:
<https://fractalsoftworks.com/2026-11-11/starsector-0-98-5a-release/>

I bumped this by hand because the update script can't see the release. It
scrapes the version string out of <https://fractalsoftworks.com/preorder/>,
which answers 403 to curl, with and without a browser user agent. The download
host is fine and serves RC9 normally, so only the version and the source hash
change here.

The packaging is unchanged. All five substitutions in postPatch still matched,
and both paths the install phase drops are still there, so RC9 didn't move the
launcher layout. The launcher starts and finds the mods installed under the XDG
data directory.

Assisted-by: pi-coding-agent 1.7.0:deepseek-v4.1-flash
(cherry picked from commit 930fb4bee4d8b0b8ff351489a0b0c19ab5bb1b84)
---
 pkgs/by-name/st/starsector/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/starsector/package.nix b/pkgs/by-name/st/starsector/package.nix
index 7ec12e145902..359461306400 100644
--- a/pkgs/by-name/st/starsector/package.nix
+++ b/pkgs/by-name/st/starsector/package.nix
@@ -17,11 +17,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "starsector";
-  version = "0.98.5a-RC7";
+  version = "0.98.5a-RC9";
 
   src = fetchzip {
     url = "https://f005.backblazeb2.com/file/fractalsoftworks/release/starsector_linux-${version}.zip";
-    sha256 = "sha256-O2tKd1hOMsfHdk1spn33X7WZl2YiHupKXQQhVInH8n4=";
+    sha256 = "sha256-9OevINVphu5ZKcOPFxiXVYo5uqfsgO1bRBYUau5BH2c=";
   };
 
   nativeBuildInputs = [
