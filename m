From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openjfx*: do not force strictDeps/structuredAttrs to be false
Date: Fri, 04 Dec 2026 17:13:27 +0000
Message-ID: <597569.patch.51416a95f9e0@nixpkgs.nixlore.dev>
In-Reply-To: <597569@nixpkgs.nixlore.dev>
References: <597569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597569/commits/51416a95f9e0819f120265785fef9756b5af083d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead, set them to true for the new version, but leave them undefined
for the old ones. Otherwise this interferes needlessly with
{strictDeps,structuredAttrs}ByDefault and testing in that area.
---
 pkgs/by-name/op/openjfx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openjfx/package.nix b/pkgs/by-name/op/openjfx/package.nix
index 8daf80a650e8..f4b131119100 100644
--- a/pkgs/by-name/op/openjfx/package.nix
+++ b/pkgs/by-name/op/openjfx/package.nix
@@ -70,8 +70,8 @@ stdenv.mkDerivation {
 
   inherit (source) src;
 
-  __structuredAttrs = atLeast27;
-  strictDeps = atLeast27;
+  ${if atLeast27 then "__structuredAttrs" else null} = true;
+  ${if atLeast27 then "strictDeps" else null} = true;
 
   patches =
     lib.optionals (!atLeast23) (
