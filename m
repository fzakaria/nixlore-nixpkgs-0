From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-freeze: rename from hyprfreeze; 1.2.0 -> 2.0.2
Date: Fri, 24 Apr 2026 11:01:05 +0000
Message-ID: <508697.rc3137240093@nixpkgs.nixlore.dev>
In-Reply-To: <508697.patch.35338c5cbbe1@nixpkgs.nixlore.dev>
References: <508697@nixpkgs.nixlore.dev> <508697.patch.35338c5cbbe1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508697#discussion_r3137240093
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wl-freeze/package.nix b/pkgs/by-name/wl/wl-freeze/package.nix
> @@ -10,33 +10,36 @@
> [...]
>  
>      # Install shell completions
> -    install -Dm444 completions/bash/hyprfreeze $out/share/bash-completion/completions/hyprfreeze
> -    install -Dm444 completions/zsh/_hyprfreeze $out/share/zsh/site-functions/_hyprfreeze
> -    install -Dm444 completions/fish/hyprfreeze.fish $out/share/fish/completions/hyprfreeze.fish
> +    install -Dm444 completions/bash/wl-freeze $out/share/bash-completion/completions/wl-freeze
> +    install -Dm444 completions/zsh/_wl-freeze $out/share/zsh/site-functions/_wl-freeze
> +    install -Dm444 completions/fish/wl-freeze.fish $out/share/fish/completions/wl-freeze.fish

Just a thought, would it be worth adding the [installShellFiles](https://github.com/NixOS/nixpkgs/blob/30d35d0f7f76b8adb4715663d26a870a060394b7/doc/hooks/installShellFiles.section.md#L4) hook to `nativeBuildInputs` and then replacing all this with
```suggestion
    installShellCompletion \
      --cmd wl-freeze \
      --bash completions/bash/wl-freeze \
      --zsh completions/zsh/_wl-freeze \
      --fish completions/fish/wl-freeze.fish
```
Just something cool I found a few days ago, just wanted to mention it in case you thought it looked cool too. Feel free to ignore if this doesn't matter at all
