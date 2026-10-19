From: "levonk" <277861+levonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] packer: 1.15.4 -> 1.16.1
Date: Mon, 19 Oct 2026 19:53:12 +0000
Message-ID: <576090.patch.b3bfd1ceea25@nixpkgs.nixlore.dev>
In-Reply-To: <576090@nixpkgs.nixlore.dev>
References: <576090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576090/commits/b3bfd1ceea250e426a6a6feda1cbbe0b45c385e4
X-GitHub-Login: levonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes a SIGSEGV on aarch64-darwin: packer <= 1.16.0 vendors
github.com/shoenig/go-m1cpu v0.1.5, whose init() dereferences a NULL
CFTypeRef when the "voltage-states5-sram" IOKit property is absent
(newer Apple Silicon). v1.16.1 bumps go-m1cpu to v0.2.2, which
NULL-checks registry properties and selects the voltage-state index
per CPU model.

Changelog: https://github.com/hashicorp/packer/blob/v1.16.1/CHANGELOG.md
Diff: https://github.com/hashicorp/packer/compare/v1.15.4...v1.16.1

Assisted-by: Devin (SWE-2 High)
---
 pkgs/by-name/pa/packer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/packer/package.nix b/pkgs/by-name/pa/packer/package.nix
index 9989270b49dc..5425a184d402 100644
--- a/pkgs/by-name/pa/packer/package.nix
+++ b/pkgs/by-name/pa/packer/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "packer";
-  version = "1.15.4";
+  version = "1.16.1";
 
   src = fetchFromGitHub {
     owner = "hashicorp";
     repo = "packer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mhHES+/FCvVBBQm1qDQeH6WY2c9hIV7N3iFBCqJqJLw=";
+    hash = "sha256-2XtuVP4CDJjpylLsSClukDdSaosn45hw46SceqoNESg=";
   };
 
-  vendorHash = "sha256-HMaT1TZ2lHcKiKpZLZdRkmePb6SWV+z6QbS2q2rR/cY=";
+  vendorHash = "sha256-S42vmdO5rHz+DNxp6cXE/vJ4FMNx5lnCV2tnn4agkrk=";
 
   subPackages = [ "." ];
 
