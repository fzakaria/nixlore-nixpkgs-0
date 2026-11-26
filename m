From: "Maharshi Basu" <basumaharshi10@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fontforge: patch CVE-2026-135295
Date: Thu, 26 Nov 2026 06:49:25 +0000
Message-ID: <593461.patch.c7c79e687443@nixpkgs.nixlore.dev>
In-Reply-To: <593461@nixpkgs.nixlore.dev>
References: <593461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593461/commits/c7c79e687443563e311d3d6bc2f1bfed3f28ed4b
X-GitHub-Login: MashyBasker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport upstream fix for the heap out-of-bounds write in the PCF
encodings table parser.

PR: https://github.com/fontforge/fontforge/pull/5957
---
 pkgs/by-name/fo/fontforge/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/fo/fontforge/package.nix b/pkgs/by-name/fo/fontforge/package.nix
index 8197a82a0c25..c201b434ef57 100644
--- a/pkgs/by-name/fo/fontforge/package.nix
+++ b/pkgs/by-name/fo/fontforge/package.nix
@@ -70,6 +70,11 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/fontforge/fontforge/commit/6aea6db5da332d8ac94e3501bb83c1b21f52074d.patch";
       hash = "sha256-3KsWSXVRpPJbytVmzjExCGw6IaCgcrKwqQGRKpQAOiY=";
     })
+    (fetchpatch {
+      name = "CVE-2026-135295.patch";
+      url = "https://github.com/fontforge/fontforge/commit/65e80b5dfb6691a1c8a532cfbb8ec905949e0c9a.patch";
+      hash = "sha256-1jR3pqUu0xMZyBfUdDZ6W/f2A82Eyn7ftHfKprhXPHY=";
+    })
   ];
 
   # use $SOURCE_DATE_EPOCH instead of non-deterministic timestamps
