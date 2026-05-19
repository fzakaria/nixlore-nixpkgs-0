From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] mitm-cache.fetch: fix sema-unused-def-lambda-witharg-formal
Date: Tue, 19 May 2026 13:12:18 +0000
Message-ID: <521940.patch.377aa41e855a@nixpkgs.nixlore.dev>
In-Reply-To: <521940@nixpkgs.nixlore.dev>
References: <521940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521940/commits/377aa41e855a407818456e4a3ef5bc2a3d6609ce
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 3.1 Pro
---
 pkgs/by-name/mi/mitm-cache/fetch.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mi/mitm-cache/fetch.nix b/pkgs/by-name/mi/mitm-cache/fetch.nix
index 6917bbeb8ce2..9c8d8017f8d7 100644
--- a/pkgs/by-name/mi/mitm-cache/fetch.nix
+++ b/pkgs/by-name/mi/mitm-cache/fetch.nix
@@ -62,8 +62,10 @@ runCommand name (
   removeAttrs attrs [
     "name"
     "data"
+    "dontFixup"
   ]
   // {
+    inherit dontFixup;
     passthru = (attrs.passthru or { }) // {
       data = writeText "deps.json" (builtins.toJSON data);
     };
