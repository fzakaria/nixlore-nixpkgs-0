From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librewolf-bin: mark with `knownVulnerabilities` due to lack of maintenance in nixpkgs
Date: Thu, 25 Dec 2025 08:59:01 +0000
Message-ID: <474035.patch.74a058bfd7ff@nixpkgs.nixlore.dev>
In-Reply-To: <474035@nixpkgs.nixlore.dev>
References: <474035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474035/commits/74a058bfd7ffa8ab2ff890ab1764aebff51280f2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This security-critical package is currently not maintained well enough
to be kept as is.
We are currently providing a 4 months old version which is not
acceptable for a browser. PR #464467 created by r-ryantm 3 weeks ago was
not handled by anyone.

See also #416711 for previous discussions.

(cherry picked from commit 1c009d547d610979da59d10a93dbad485942c87f)
---
 pkgs/by-name/li/librewolf-bin-unwrapped/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix b/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
index 1bd8a3242013..03ce92adf84a 100644
--- a/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
+++ b/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
@@ -113,5 +113,8 @@ stdenv.mkDerivation {
     mainProgram = "librewolf";
     hydraPlatforms = [ ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    knownVulnerabilities = [
+      "librewolf-bin lacks maintenance in nixpkgs, consider using an alternative"
+    ];
   };
 }
