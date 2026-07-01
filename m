From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ollama: replace gnu parallel with xargs for paralellism
Date: Wed, 01 Jul 2026 13:16:22 +0000
Message-ID: <537418.rc3506203949@nixpkgs.nixlore.dev>
In-Reply-To: <537418.patch.5fbdffc22319@nixpkgs.nixlore.dev>
References: <537418@nixpkgs.nixlore.dev> <537418.patch.5fbdffc22319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537418#discussion_r3506203949
X-GitHub-Login: copilot-pull-request-reviewer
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

`xargs` will run the command even when there is no input unless `-r/--no-run-if-empty` is used (e.g., when `services.ollama.syncModels = true` but `services.ollama.loadModels = [ ]`). That would result in an `ollama pull` invocation with an empty model name. Add `-r` (and ideally avoid `-I` by using NUL delim + `-n 1`) to ensure nothing runs when the model list is empty.
