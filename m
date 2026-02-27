From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.aiosendspin: exclude from automatic updates
Date: Fri, 27 Feb 2026 21:58:02 +0000
Message-ID: <494989.patch.5669fa7f120a@nixpkgs.nixlore.dev>
In-Reply-To: <494989@nixpkgs.nixlore.dev>
References: <494989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494989/commits/5669fa7f120a2051dd77d3aa03d5491813f75a7d
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To prevent 9c5a22f426cdefae0c3dbbd4f8059cdf4e2e8a3a from happening
again.

Co-authored-by: Martin Weinelt <hexa@darmstadt.ccc.de>
---
 pkgs/development/python-modules/aiosendspin/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/aiosendspin/default.nix b/pkgs/development/python-modules/aiosendspin/default.nix
index aba70a364c09..f9c5f4a92c0f 100644
--- a/pkgs/development/python-modules/aiosendspin/default.nix
+++ b/pkgs/development/python-modules/aiosendspin/default.nix
@@ -55,6 +55,9 @@ buildPythonPackage rec {
     "aiosendspin"
   ];
 
+  # needs manual compat testing with music-assistant (sendspin provider)
+  passthru.skipBulkUpdate = true; # nixpkgs-update: no auto update
+
   meta = {
     changelog = "https://github.com/Sendspin/aiosendspin/releases/tag/${src.tag}";
     description = "Async Python library implementing the Sendspin Protocol";
