From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tdarr: add missing options, fix major propagation bug
Date: Sun, 28 Jun 2026 16:27:45 +0000
Message-ID: <506201.rc3488182146@nixpkgs.nixlore.dev>
In-Reply-To: <506201.patch.8c66bf04962d@nixpkgs.nixlore.dev>
References: <506201@nixpkgs.nixlore.dev> <506201.patch.8c66bf04962d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506201#discussion_r3488182146
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tdarr/tdarr.md b/nixos/modules/services/misc/tdarr/tdarr.md
> @@ -167,6 +167,13 @@ Path translators enable cross-mount-point file access by mapping server paths to
>  }
>  ```
>  
> +::: {.note}
> +`pathTranslators` cannot be set via environment variables (a tdarr upstream
> +limitation), so they are written to the node's JSON config file.  The module
> +writes all node settings to this file to prevent tdarr from resetting
> +`pathTranslators` to its empty default on startup.

```suggestion
`pathTranslators` cannot be set via environment variables (a tdarr upstream limitation), so they are written to the node's JSON config file.
The module
writes all node settings to this file to prevent tdarr from resetting `pathTranslators` to its empty default on startup.
```
