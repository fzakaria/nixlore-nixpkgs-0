From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildstream: make plugin packages overridable, add community plugins flag
Date: Fri, 25 Sep 2026 15:19:27 +0000
Message-ID: <566888.patch.d79d6889c1f1@nixpkgs.nixlore.dev>
In-Reply-To: <566888@nixpkgs.nixlore.dev>
References: <566888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566888/commits/d79d6889c1f1d336e9fc067c3584fe9ceef34813
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turn the buildstream-plugins input from a hardcoded
python3Packages.buildstream-plugins reference into an overridable
function argument (still defaulting to the same attr), so consumers can
.override it independently of the existing enableBuildstreamPlugins
flag.

Add a new, overridable buildstream-plugins-community input (defaulting
to python3Packages.buildstream-plugins-community) together with a
matching enableBuildstreamPluginsCommunity flag, defaulting to false,
to optionally pull in the community plugin set.

Assisted-by: Claude <noreply@anthropic.com>
---
 pkgs/by-name/bu/buildstream/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bu/buildstream/package.nix b/pkgs/by-name/bu/buildstream/package.nix
index 16cd4db146ff..b6069645663b 100644
--- a/pkgs/by-name/bu/buildstream/package.nix
+++ b/pkgs/by-name/bu/buildstream/package.nix
@@ -20,7 +20,10 @@
   versionCheckHook,
 
   # Optional features
+  buildstream-plugins ? python3Packages.buildstream-plugins,
+  buildstream-plugins-community ? python3Packages.buildstream-plugins-community,
   enableBuildstreamPlugins ? true,
+  enableBuildstreamPluginsCommunity ? false,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -60,7 +63,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     ujson
   ])
   ++ lib.optionals enableBuildstreamPlugins [
-    python3Packages.buildstream-plugins
+    buildstream-plugins
+  ]
+  ++ lib.optionals enableBuildstreamPluginsCommunity [
+    buildstream-plugins-community
   ];
 
   nativeBuildInputs = [
