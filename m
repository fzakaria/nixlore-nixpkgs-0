From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] davinci-resolve: only add updateScript to non-studio
Date: Mon, 04 Aug 2025 01:33:27 +0000
Message-ID: <430805.patch.af5f564acd27@nixpkgs.nixlore.dev>
In-Reply-To: <430805@nixpkgs.nixlore.dev>
References: <430805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430805/commits/af5f564acd27d062734ac16275253eb588eef6d4
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an attempt to “fix” automated updates having the commit message
prefixed with `davinci-resolve-studio:`. Now they should always be
`davinci-resolve:`. In theory it should be `davinci-resolve{,-studio}:`,
but this seems fine (and is realistically how we prefix human-made ones
anyway). Idea here is that automated update will only ever happen for
the non-studio (which updates both).
---
 pkgs/by-name/da/davinci-resolve/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/da/davinci-resolve/package.nix b/pkgs/by-name/da/davinci-resolve/package.nix
index e04b6427c9ca..edf1c0cc42f2 100644
--- a/pkgs/by-name/da/davinci-resolve/package.nix
+++ b/pkgs/by-name/da/davinci-resolve/package.nix
@@ -269,6 +269,8 @@ buildFHSEnv {
 
   passthru = {
     inherit davinci;
+  }
+  // lib.optionalAttrs (!studioVariant) {
     updateScript = lib.getExe (writeShellApplication {
       name = "update-davinci-resolve";
       runtimeInputs = [
