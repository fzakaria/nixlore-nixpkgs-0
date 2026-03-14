From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/borgbackup: Add option `randomizedOffset`
Date: Sat, 14 Mar 2026 20:56:25 +0000
Message-ID: <478737.rc2935817583@nixpkgs.nixlore.dev>
In-Reply-To: <478737.patch.1d58e8b4c8e7@nixpkgs.nixlore.dev>
References: <478737@nixpkgs.nixlore.dev> <478737.patch.1d58e8b4c8e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478737#discussion_r2935817583
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -500,6 +501,20 @@ in
>                '';
>              };
>  
> +            randomizedOffset = lib.mkOption {

As mentioned in https://github.com/NixOS/nixpkgs/pull/494875, this should leverage the existing `randomizedDelaySec` pattern:

```suggestion
            randomizedDelaySec = lib.mkOption {
```

Should this PR be superseded by the independantly created https://github.com/NixOS/nixpkgs/pull/494875? Sorry for not finding this PR earlier. @Necoro, I could add you as a Co-author in https://github.com/NixOS/nixpkgs/pull/494875 if you want.
