From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/20] ryzen-monitor-ng: fix updateScript tag prefix
Date: Wed, 18 Nov 2026 20:06:43 +0000
Message-ID: <590055.patch.1d8c981f4a56@nixpkgs.nixlore.dev>
In-Reply-To: <590055@nixpkgs.nixlore.dev>
References: <590055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590055/commits/1d8c981f4a56118c2fee95a5f70de85431c92b48
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream tags releases as v<version>, but unstableGitUpdater expects the nearest git tag to start with a digit, so the bot stops with "Last tag 'v2.2.1' does not start with a digit". Set tagPrefix = "v", so the next version is 2.2.1-unstable-DATE. No derivation change.

Assisted-by: Claude Code
---
 pkgs/by-name/ry/ryzen-monitor-ng/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ry/ryzen-monitor-ng/package.nix b/pkgs/by-name/ry/ryzen-monitor-ng/package.nix
index 3d179324933f..8f6828d8f8d5 100644
--- a/pkgs/by-name/ry/ryzen-monitor-ng/package.nix
+++ b/pkgs/by-name/ry/ryzen-monitor-ng/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation {
 
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
 
-  passthru.updateScript = unstableGitUpdater { };
+  passthru.updateScript = unstableGitUpdater { tagPrefix = "v"; };
 
   meta = {
     description = "Access Ryzen SMU information exposed by the ryzen_smu driver";
