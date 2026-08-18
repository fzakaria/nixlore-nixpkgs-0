From: "wrvsrx" <wrvsrx@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lark-cli: version metaData fetch derivation name
Date: Tue, 18 Aug 2026 18:04:34 +0000
Message-ID: <554000.patch.f52b70ac962b@nixpkgs.nixlore.dev>
In-Reply-To: <554000@nixpkgs.nixlore.dev>
References: <554000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554000/commits/f52b70ac962bb020408e77ac905843f93c9a8c8d
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inherit the package version into the metaData fetchurl call so the fixed-output derivation name changes on every release.

Previously the derivation name was always meta_data.json, so after a version bump Nix would keep reusing the old cached store path (same name plus same stale hash) and silently build against the old meta_data.json even if the upstream content had changed.

With the version in the name, a release whose meta_data.json content changed but whose hash was not updated now fails the fetchurl hash check loudly instead of quietly using the stale metadata.
---
 pkgs/by-name/la/lark-cli/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/la/lark-cli/package.nix b/pkgs/by-name/la/lark-cli/package.nix
index f857827a96f1..6abd1b6077f2 100644
--- a/pkgs/by-name/la/lark-cli/package.nix
+++ b/pkgs/by-name/la/lark-cli/package.nix
@@ -26,7 +26,8 @@ buildGoModule (finalAttrs: {
   subPackages = [ "." ];
 
   metaData = fetchurl {
-    name = "meta_data.json";
+    pname = "meta_data.json";
+    inherit (finalAttrs) version;
     url = "https://open.feishu.cn/api/tools/open/api_definition?protocol=meta&client_version=v${finalAttrs.version}";
     hash = "sha256-ihPrq/VzFIBnlrKxE2762NpQZzBRk7ylM3Mvg0iJfCE=";
     postFetch = ''
