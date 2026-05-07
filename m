From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv/check-meta: avoid running platformMatch if we can help it
Date: Thu, 07 May 2026 05:24:04 +0000
Message-ID: <517542.patch.2059866080f7@nixpkgs.nixlore.dev>
In-Reply-To: <517542@nixpkgs.nixlore.dev>
References: <517542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517542/commits/2059866080f73876486d11d2be85062cff7e5815
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/check-meta.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 404debbf1b06..910fe5d1aa32 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -125,7 +125,11 @@ let
   # Logical inversion of meta.availableOn for hostPlatform
   hasUnsupportedPlatform =
     let
-      anyHostPlatform = any (platformMatch hostPlatform);
+      inherit (hostPlatform) system;
+      # in almost all cases, meta.platforms is a simple list of strings, and we
+      # can just check if it contains the current system. we only run the more
+      # intensive platformMatch if necessary
+      anyHostPlatform = list: elem system list || any (platformMatch hostPlatform) list;
     in
     pkg:
     pkg ? meta.platforms && !(anyHostPlatform pkg.meta.platforms)
