From: "David Flanagan" <david@rawkode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cue.validator: fix deprecated --strict flag
Date: Thu, 07 Aug 2025 18:24:25 +0000
Message-ID: <431813.patch.dcfb3202bd9c@nixpkgs.nixlore.dev>
In-Reply-To: <431813@nixpkgs.nixlore.dev>
References: <431813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431813/commits/dcfb3202bd9cc8b83d17cbe9b1a539120c3ddd11
X-GitHub-Login: rawkode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The --strict flag was deprecated in CUE 0.14.0 and causes NixOS builds
to fail with: '--strict is deprecated; use "jsonschema+strict:" as
shown in "cue help filetypes"'

Since strict validation is now the default behavior in CUE, we can
safely remove this flag without changing functionality.
---
 pkgs/by-name/cu/cue/validator.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/cu/cue/validator.nix b/pkgs/by-name/cu/cue/validator.nix
index 48c69f6c9bf1..c74c57cf93fe 100644
--- a/pkgs/by-name/cu/cue/validator.nix
+++ b/pkgs/by-name/cu/cue/validator.nix
@@ -15,7 +15,6 @@ cueSchemaFile:
 writeShellScript "validate-using-cue" ''
   ${cue}/bin/cue \
     --all-errors \
-    --strict \
     vet \
     --concrete \
     "$1" \
