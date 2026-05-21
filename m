From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security: warn if wrappers are disabled and wrappers are defined
Date: Thu, 21 May 2026 02:32:16 +0000
Message-ID: <519464.rc3278301876@nixpkgs.nixlore.dev>
In-Reply-To: <519464.rc3277866398@nixpkgs.nixlore.dev>
References: <519464@nixpkgs.nixlore.dev> <519464.rc3277866398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519464#discussion_r3278301876
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
> @@ -245,134 +245,156 @@ in
> [...]
> +            );
> +          message = ''
> +            security.enableWrappers is disabled but normal users are defined
> +            (${
> +              lib.concatStringsSep ", " (
> +                lib.mapAttrsToList (n: _: n) (lib.filterAttrs (_: u: u.isNormalUser) config.users.users)
> +              )
> +            }). Without SUID wrappers, users cannot login. Either enable wrappers or remove all normal user accounts.

Well, that's interesting. I tried sddm and it seems to also breaks similarly. For the record I get stuff like:

```
sddm-helper[1133]: pam_unix(sddm-autologin:account): helper binary execve failed: No such file or directory
(systemd)[1145]: pam_unix(systemd-user:account): helper binary execve failed: No such file or directory
```
