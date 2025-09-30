From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: disable Bcachefs configs for version >= 6.18
Date: Tue, 30 Sep 2025 10:16:32 +0000
Message-ID: <447434.rc2390733384@nixpkgs.nixlore.dev>
In-Reply-To: <447434.patch.eb37ad938690@nixpkgs.nixlore.dev>
References: <447434@nixpkgs.nixlore.dev> <447434.patch.eb37ad938690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447434#discussion_r2390733384
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -708,8 +708,8 @@ let
>  
>        BTRFS_FS_POSIX_ACL = yes;
>  
> -      BCACHEFS_QUOTA = whenAtLeast "6.7" (option yes);
> -      BCACHEFS_POSIX_ACL = whenAtLeast "6.7" (option yes);
> +      BCACHEFS_QUOTA = whenBetween "6.7" "6.17" (option yes);
> +      BCACHEFS_POSIX_ACL = whenBetween "6.7" "6.17" (option yes);

```suggestion
      BCACHEFS_POSIX_ACL = whenBetween "6.7" "6.18" (option yes);
```

```
nix-repl> (kernel.whenHelpers "6.17").whenBetween "6.7" "6.17" {}
{
  _type = "if";
  condition = false;
  content = { ... };
}
```
