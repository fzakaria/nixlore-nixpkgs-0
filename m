From: "Carl Sverre" <82591+carlsverre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] snouty: install the docker-credential-snouty helper
Date: Mon, 09 Nov 2026 18:37:20 +0000
Message-ID: <585621.patch.0bbbbb28285b@nixpkgs.nixlore.dev>
In-Reply-To: <585621@nixpkgs.nixlore.dev>
References: <585621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585621/commits/0bbbbb28285b7cfc3d80a40bb835c0531d06ed03
X-GitHub-Login: carlsverre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Docker and Podman run a credential helper named in credHelpers as
docker-credential-<name>. snouty acts as the helper for the tenant
registry when it is started as docker-credential-snouty, and upstream's
installer and package.nix create that name as a symlink to snouty.

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/sn/snouty/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sn/snouty/package.nix b/pkgs/by-name/sn/snouty/package.nix
index 5d638602544e..83a886108f9d 100644
--- a/pkgs/by-name/sn/snouty/package.nix
+++ b/pkgs/by-name/sn/snouty/package.nix
@@ -37,7 +37,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     sqlite
   ];
 
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+  # Docker and Podman run the credential helper as docker-credential-snouty,
+  # and snouty acts as the helper when it is started by that name.
+  postInstall = ''
+    ln -s snouty $out/bin/docker-credential-snouty
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd snouty \
       --bash <($out/bin/snouty completions bash) \
       --fish <($out/bin/snouty completions fish) \
