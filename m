From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oras: fix tests on darwin
Date: Wed, 26 Aug 2026 09:19:14 +0000
Message-ID: <556681.patch.48a418b4ecc7@nixpkgs.nixlore.dev>
In-Reply-To: <556681@nixpkgs.nixlore.dev>
References: <556681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556681/commits/48a418b4ecc7703c4c2eb19f41e6edafad7f7872
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit caa8e339dfb673930633f6a09cd5c0ee6089a447)
---
 pkgs/by-name/or/oras/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/or/oras/package.nix b/pkgs/by-name/or/oras/package.nix
index 92bdce4c59ab..df6c933ad94a 100644
--- a/pkgs/by-name/or/oras/package.nix
+++ b/pkgs/by-name/or/oras/package.nix
@@ -11,6 +11,9 @@ buildGoModule (finalAttrs: {
   pname = "oras";
   version = "1.3.3";
 
+  # required for tests
+  __darwinAllowLocalNetworking = true;
+
   src = fetchFromGitHub {
     owner = "oras-project";
     repo = "oras";
