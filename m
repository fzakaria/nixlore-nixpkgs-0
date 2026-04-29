From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] testers.lycheeLinkCheck: use structuredAttrs
Date: Wed, 29 Apr 2026 08:45:12 +0000
Message-ID: <514684.patch.f9be9e95fb72@nixpkgs.nixlore.dev>
In-Reply-To: <514684@nixpkgs.nixlore.dev>
References: <514684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514684/commits/f9be9e95fb727aee64abf98a328b2a0179fc6655
X-GitHub-Login: thomas-zahner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes it easy to use arrays in next commits.
---
 pkgs/build-support/testers/lychee.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/testers/lychee.nix b/pkgs/build-support/testers/lychee.nix
index bad1656cfc72..1976b6eb959f 100644
--- a/pkgs/build-support/testers/lychee.nix
+++ b/pkgs/build-support/testers/lychee.nix
@@ -40,6 +40,7 @@ let
     }:
     stdenv.mkDerivation (finalAttrs: {
       name = "lychee-link-check";
+      __structuredAttrs = true;
       inherit site;
       nativeBuildInputs = [
         finalAttrs.passthru.lychee
