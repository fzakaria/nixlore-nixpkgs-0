From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claude-code: fix voice mode missing library
Date: Mon, 11 May 2026 08:16:12 +0000
Message-ID: <518968.patch.f3b7ad294a0c@nixpkgs.nixlore.dev>
In-Reply-To: <518968@nixpkgs.nixlore.dev>
References: <518968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518968/commits/f3b7ad294a0cf6720644c28a1f83e75613e0312e
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/claude-code/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
index ace41055c5f9..ef55c439a5b9 100644
--- a/pkgs/by-name/cl/claude-code/package.nix
+++ b/pkgs/by-name/cl/claude-code/package.nix
@@ -11,6 +11,7 @@
   autoPatchelfHook,
   procps,
   ripgrep,
+  sox,
   bubblewrap,
   socat,
   versionCheckHook,
@@ -68,6 +69,8 @@ stdenv.mkDerivation (finalAttrs: {
           ++ lib.optionals stdenv.hostPlatform.isLinux [
             bubblewrap
             socat
+            # required for /voice mode audio recording
+            sox
           ]
         )
       }
