From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openfec: enable strictDeps, __structuredAttrs
Date: Mon, 30 Nov 2026 16:09:03 +0000
Message-ID: <595642.patch.7fe552820f2c@nixpkgs.nixlore.dev>
In-Reply-To: <595642@nixpkgs.nixlore.dev>
References: <595642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595642/commits/7fe552820f2c9d91374b01be327a7e8db2b9bad9
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/op/openfec/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/op/openfec/package.nix b/pkgs/by-name/op/openfec/package.nix
index 622b41222275..cd53c5a796ea 100644
--- a/pkgs/by-name/op/openfec/package.nix
+++ b/pkgs/by-name/op/openfec/package.nix
@@ -49,6 +49,9 @@ stdenv.mkDerivation (finalAttrs: {
       ln -s libopenfec${so} $out/lib/libopenfec${so}.1
     '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   passthru.updateScript = gitUpdater {
     url = "https://github.com/roc-streaming/openfec.git";
     rev-prefix = "v";
