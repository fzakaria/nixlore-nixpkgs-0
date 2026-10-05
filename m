From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php: enable strictDeps and __structuredAttrs
Date: Mon, 05 Oct 2026 09:07:11 +0000
Message-ID: <570443.patch.712b2179cf90@nixpkgs.nixlore.dev>
In-Reply-To: <570443@nixpkgs.nixlore.dev>
References: <570443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570443/commits/712b2179cf908511d078257c7a790f1303c4d62d
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/generic.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
index 98d73b639e79..664985ce0755 100644
--- a/pkgs/development/interpreters/php/generic.nix
+++ b/pkgs/development/interpreters/php/generic.nix
@@ -147,6 +147,8 @@ let
             phpWithExtensions = symlinkJoin {
               pname = "php-with-extensions";
               inherit (php) version;
+              strictDeps = true;
+              __structuredAttrs = true;
               nativeBuildInputs = [ makeBinaryWrapper ];
               passthru = php.passthru // {
                 buildEnv = mkBuildEnv allArgs allExtensionFunctions;
