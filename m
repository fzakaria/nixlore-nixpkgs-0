From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] headplane: allow freeformType in settings
Date: Sun, 23 Aug 2026 22:29:46 +0000
Message-ID: <555876.patch.286ec5711d8d@nixpkgs.nixlore.dev>
In-Reply-To: <555876@nixpkgs.nixlore.dev>
References: <555876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555876/commits/286ec5711d8def70a94f581f5126c29f2292bede
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/headplane.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/networking/headplane.nix b/nixos/modules/services/networking/headplane.nix
index 0de9b56c0963..e59e3fe8d6af 100644
--- a/nixos/modules/services/networking/headplane.nix
+++ b/nixos/modules/services/networking/headplane.nix
@@ -47,9 +47,11 @@ in
         See <https://github.com/tale/headplane/blob/main/config.example.yaml>.
       '';
       type = types.submodule {
+        freeformType = settingsFormat.type;
         options = {
           server = mkOption {
             type = types.submodule {
+              freeformType = settingsFormat.type;
               options = {
                 host = mkOption {
                   type = types.str;
@@ -215,6 +217,7 @@ in
 
           headscale = mkOption {
             type = types.submodule {
+              freeformType = settingsFormat.type;
               options = {
                 api_key_path = mkOption {
                   type = types.nullOr types.path;
