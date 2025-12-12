From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] nixos/virtualisation/podman: fix negated logic
Date: Fri, 12 Dec 2025 22:22:50 +0000
Message-ID: <470269.patch.02f8b222fcdd@nixpkgs.nixlore.dev>
In-Reply-To: <470269@nixpkgs.nixlore.dev>
References: <470269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470269/commits/02f8b222fcdd2dfc97d14d7a0b2751579a8e217a
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- !stdenv.buildPlatform.canExecute stdenv.hostPlatform is incorrect.

- Example: buildPlatform = x86_64, hostPlatform = aarch64, x86_64 cannot
  execute (without emulation) aarch64 so this results in !false, which
  is true. This means that the optional string is inserted and x86_64
  will try to run aarch64 docker.

(cherry picked from commit 2d293c04dbf01072867bb4540bc00a72c66fd5eb)
---
 nixos/modules/virtualisation/podman/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/podman/default.nix b/nixos/modules/virtualisation/podman/default.nix
index df5d3e27acfb..21a0e083d871 100644
--- a/nixos/modules/virtualisation/podman/default.nix
+++ b/nixos/modules/virtualisation/podman/default.nix
@@ -35,7 +35,7 @@ let
             ln -s $f $man/share/man/man1/$basename
           done
         ''
-        + lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+        + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
           export HOME=$(mktemp -d) # work around `docker <cmd>`
           installShellCompletion --cmd docker \
             --bash <($out/bin/docker completion bash) \
