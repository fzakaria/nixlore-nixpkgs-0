From: "Sam Pointon" <sampointon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cloudflared: allow systemd credentials as relative paths
Date: Sat, 18 Apr 2026 18:10:19 +0000
Message-ID: <511198.patch.39763c091554@nixpkgs.nixlore.dev>
In-Reply-To: <511198@nixpkgs.nixlore.dev>
References: <511198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511198/commits/39763c091554f7bf739d14d5b3f79eb894fb6554
X-GitHub-Login: sepointon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, credentialsFile had to be absolute. This made using systemd
credentials annoying, as credential names aren't absolute. This made
passing the cloudflared credential around as a systemd credential
somewhat annoying, which is painful because systemd credentials are
great for plumbing secrets around systemd containers.

Allowing systemd credential names actually requires no config changes,
only options schema changes: LoadCredential looks up non-absolute paths
relative to the credential search path, so the right thing will happen
just by allowing paths to be relative.
---
 nixos/modules/services/networking/cloudflared.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/cloudflared.nix b/nixos/modules/services/networking/cloudflared.nix
index 37889c7308da..e098108ce503 100644
--- a/nixos/modules/services/networking/cloudflared.nix
+++ b/nixos/modules/services/networking/cloudflared.nix
@@ -203,11 +203,13 @@ in
               inherit certificateFile originRequest;
 
               credentialsFile = lib.mkOption {
-                type = lib.types.path;
+                type = lib.types.pathWith { };
                 description = ''
                   Credential file.
 
                   See [Credentials file](https://developers.cloudflare.com/cloudflare-one/connections/connect-apps/install-and-setup/tunnel-useful-terms/#credentials-file).
+
+                  A relative filename will be searched for as a [systemd credential](https://systemd.io/CREDENTIALS/).
                 '';
               };
 
