From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] check-meta: Accept outputs attribute
Date: Sat, 08 Nov 2025 15:15:31 +0000
Message-ID: <459780.patch.681039bad3be@nixpkgs.nixlore.dev>
In-Reply-To: <459780@nixpkgs.nixlore.dev>
References: <459780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459780/commits/681039bad3be62c5394ca65daf513e997b1dbb9d
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/check-meta.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index c1611c7dc624..66328ba3be6c 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -448,6 +448,9 @@ let
       teamsPosition = any;
 
       identifiers = attrs;
+
+      # Output-specific metadata (shallow check, because cyclic)
+      outputs = attrsOf attrs;
     };
 
   checkMetaAttr =
