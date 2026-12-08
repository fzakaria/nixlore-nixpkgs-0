From: "Maharshi Basu" <basumaharshi10@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fontforge: patch CVE-2026-135295
Date: Tue, 08 Dec 2026 21:22:59 +0000
Message-ID: <599575.patch.9faa9bd00c63@nixpkgs.nixlore.dev>
In-Reply-To: <599575@nixpkgs.nixlore.dev>
References: <599575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599575/commits/9faa9bd00c6314d7460467b67638496b82c5ddb4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport upstream fix for the heap out-of-bounds write in the PCF
encodings table parser.

PR: https://github.com/fontforge/fontforge/pull/5957
(cherry picked from commit c7c79e687443563e311d3d6bc2f1bfed3f28ed4b)
---
 pkgs/by-name/fo/fontforge/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/fo/fontforge/package.nix b/pkgs/by-name/fo/fontforge/package.nix
index 4cdcfacbb326..f4fae97cfb74 100644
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
