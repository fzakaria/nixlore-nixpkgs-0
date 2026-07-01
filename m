From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ollama: replace gnu parallel with xargs for paralellism
Date: Wed, 01 Jul 2026 13:25:35 +0000
Message-ID: <537418.rc3506269515@nixpkgs.nixlore.dev>
In-Reply-To: <537418.rc3506203949@nixpkgs.nixlore.dev>
References: <537418@nixpkgs.nixlore.dev> <537418.rc3506203949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537418#discussion_r3506269515
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
> @@ -344,7 +346,7 @@ in
>              fi
>            ''}
>  
> -          '${parallel}' --tag '${ollama}' pull ::: ${lib.escapeShellArgs cfg.loadModels}
> +          printf "%s\n" ${lib.escapeShellArgs cfg.loadModels} | '${xargs}' -I {} -P "$('${nproc}')" '${ollama}' pull {}

Invalid. as we are checking it here.

```
systemd.services.ollama-model-loader = lib.mkIf (cfg.loadModels != [ ] || cfg.syncModels) {
```
