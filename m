From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/46] claude-code: fix issue with DEV=true
Date: Thu, 21 Aug 2025 06:24:58 +0000
Message-ID: <435492.patch.24a7f0eb8956@nixpkgs.nixlore.dev>
In-Reply-To: <435492@nixpkgs.nixlore.dev>
References: <435492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435492/commits/24a7f0eb89567d663025b53afb863602a85a658e
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running in environments where DEV=true is set, claude would fail
with:

   TypeError: window.WebSocket is not a constructor

(cherry picked from commit 6ec4d5f023c3c000cda569255a3486e8710c39bf)
---
 pkgs/by-name/cl/claude-code/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
index 24dfdbe5623e..f4865fa4ab91 100644
--- a/pkgs/by-name/cl/claude-code/package.nix
+++ b/pkgs/by-name/cl/claude-code/package.nix
@@ -28,9 +28,11 @@ buildNpmPackage rec {
 
   # `claude-code` tries to auto-update by default, this disables that functionality.
   # https://docs.anthropic.com/en/docs/agents-and-tools/claude-code/overview#environment-variables
+  # The DEV=true env var causes claude to crash with `TypeError: window.WebSocket is not a constructor`
   postInstall = ''
     wrapProgram $out/bin/claude \
-      --set DISABLE_AUTOUPDATER 1
+      --set DISABLE_AUTOUPDATER 1 \
+      --unset DEV
   '';
 
   passthru.updateScript = ./update.sh;
