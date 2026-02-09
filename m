From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/51] qtspim: move env variable(s) into env for structuredAttrs
Date: Mon, 09 Feb 2026 21:42:12 +0000
Message-ID: <488870.patch.11a10ac93aa7@nixpkgs.nixlore.dev>
In-Reply-To: <488870@nixpkgs.nixlore.dev>
References: <488870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488870/commits/11a10ac93aa73cd0bafab8f76776d34f308ea6d6
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/qtspim/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/qtspim/default.nix b/pkgs/development/tools/misc/qtspim/default.nix
index a8c2ce355529..deb4cbae41f0 100644
--- a/pkgs/development/tools/misc/qtspim/default.nix
+++ b/pkgs/development/tools/misc/qtspim/default.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation {
     flex
   ];
   buildInputs = [ qtbase ];
-  QT_PLUGIN_PATH = "${qtbase}/${qtbase.qtPluginPrefix}";
+  env.QT_PLUGIN_PATH = "${qtbase}/${qtbase.qtPluginPrefix}";
 
   qmakeFlags = [
     "QtSpim.pro"
