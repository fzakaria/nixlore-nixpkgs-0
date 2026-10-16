From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pinchflat: mark with knownVulnerabilities
Date: Fri, 16 Oct 2026 13:43:14 +0000
Message-ID: <574849.patch.99a4982badda@nixpkgs.nixlore.dev>
In-Reply-To: <574849@nixpkgs.nixlore.dev>
References: <574849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574849/commits/99a4982badda78e2a58d816faad26410c173d478
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lack of upstream maintenance means dependency vulnerabilities are not being addressed
---
 pkgs/by-name/pi/pinchflat/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pi/pinchflat/package.nix b/pkgs/by-name/pi/pinchflat/package.nix
index 832c86480641..e509ac90ef0d 100644
--- a/pkgs/by-name/pi/pinchflat/package.nix
+++ b/pkgs/by-name/pi/pinchflat/package.nix
@@ -89,5 +89,8 @@ beamPackages.mixRelease rec {
     maintainers = with lib.maintainers; [ charludo ];
     platforms = lib.platforms.unix;
     mainProgram = "pinchflat";
+    knownVulnerabilities = [
+      "multiple CVEs in dependencies. consider `pinchflat-ngx` fork as an alternative"
+    ];
   };
 }
