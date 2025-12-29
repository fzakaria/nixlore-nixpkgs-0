From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/roundcube: round max attachment size to next integer
Date: Mon, 29 Dec 2025 12:25:29 +0000
Message-ID: <475025.patch.9dbf8c8b3d4a@nixpkgs.nixlore.dev>
In-Reply-To: <475025@nixpkgs.nixlore.dev>
References: <475025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475025/commits/9dbf8c8b3d4ad280d4134bc03a36e7dadf690f37
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #409665

Now that minver is 2.18, we can just use `builtins.ceil` for that.

(cherry picked from commit 74c309162c3bb90ba0101d9b3929d11abfe96b4d)
---
 nixos/modules/services/mail/roundcube.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/mail/roundcube.nix b/nixos/modules/services/mail/roundcube.nix
index 6e1b83f8d1d3..b979cdd657ba 100644
--- a/nixos/modules/services/mail/roundcube.nix
+++ b/nixos/modules/services/mail/roundcube.nix
@@ -100,7 +100,8 @@ in
     maxAttachmentSize = lib.mkOption {
       type = lib.types.int;
       default = 18;
-      apply = configuredMaxAttachmentSize: "${toString (configuredMaxAttachmentSize * 1.37)}M";
+      apply =
+        configuredMaxAttachmentSize: "${toString (builtins.ceil (configuredMaxAttachmentSize * 1.37))}M";
       description = ''
         The maximum attachment size in MB.
         [upstream issue comment]: https://github.com/roundcube/roundcubemail/issues/7979#issuecomment-808879209
