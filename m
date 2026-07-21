From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@cachix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/atuin: source bash-preexec for bash integration
Date: Tue, 21 Jul 2026 15:16:54 +0000
Message-ID: <544253.patch.3846e382dc1b@nixpkgs.nixlore.dev>
In-Reply-To: <544253@nixpkgs.nixlore.dev>
References: <544253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544253/commits/3846e382dc1b78ea306ae8904d719d604139ed97
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Atuin no longer bundles bash-preexec itself; it registers its hooks
into precmd_functions/preexec_functions and relies on bash-preexec
(or blesh) to actually invoke them. Without sourcing bash-preexec
first, enableBashIntegration silently does nothing: the init script
evaluates fine but no command history is ever recorded.

Mirrors what the home-manager atuin module already does.

Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 nixos/modules/programs/atuin.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/programs/atuin.nix b/nixos/modules/programs/atuin.nix
index 51541959606a..218eaa03dfe6 100644
--- a/nixos/modules/programs/atuin.nix
+++ b/nixos/modules/programs/atuin.nix
@@ -147,6 +147,7 @@ in
 
     programs.bash.interactiveShellInit = lib.mkIf cfg.enableBashIntegration ''
       if [[ :$SHELLOPTS: =~ :(vi|emacs): ]]; then
+        source "${pkgs.bash-preexec}/share/bash/bash-preexec.sh"
         eval "$(${lib.getExe cfg.package} init bash ${escapeShellArgs cfg.flags})"
       fi
     '';
