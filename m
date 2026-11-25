From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.cord-nvim: enable structuredAttrs
Date: Wed, 25 Nov 2026 01:08:40 +0000
Message-ID: <592766.patch.3dc369a237aa@nixpkgs.nixlore.dev>
In-Reply-To: <592766@nixpkgs.nixlore.dev>
References: <592766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592766/commits/3dc369a237aa9d88320672d05edea0dd62f8b3a9
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/non-generated/cord-nvim/default.nix   | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix
index fb3bd413c594..d0fc34aa2514 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix
@@ -18,6 +18,8 @@ let
     pname = "cord";
     inherit src version;
 
+    __structuredAttrs = true;
+
     # The version in .github/server-version.txt differs from the one in Cargo.toml
     postPatch = ''
       substituteInPlace .github/server-version.txt \
@@ -27,7 +29,7 @@ let
     cargoHash = "sha256-14u3rhpDYNKZ4YLoGp6OPeeXDo3EzGYO3yhE9BkDSC0=";
 
     # cord depends on nightly features
-    RUSTC_BOOTSTRAP = 1;
+    env.RUSTC_BOOTSTRAP = 1;
 
     nativeInstallCheckInputs = [
       versionCheckHook
