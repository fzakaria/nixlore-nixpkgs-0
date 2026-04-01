From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yb: 0.1.0 -> 0.4.2, rewrite in Rust
Date: Wed, 01 Apr 2026 10:55:21 +0000
Message-ID: <504327.rc3021326307@nixpkgs.nixlore.dev>
In-Reply-To: <504327.patch.3ef9929bb2d5@nixpkgs.nixlore.dev>
References: <504327@nixpkgs.nixlore.dev> <504327.patch.3ef9929bb2d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504327#discussion_r3021326307
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yb/yb/package.nix b/pkgs/by-name/yb/yb/package.nix
> @@ -1,94 +1,206 @@
> [...]
> +  buildInputs = [ pcsclite ];
> +
> +  postInstall = ''
> +    # Shell completions (generated at runtime via clap_complete).
> +    installShellCompletion --cmd yb \
> +      --bash <(YB_COMPLETE=bash $out/bin/yb | sed \
> +        -e '/^\s*) )$/a\    compopt -o filenames 2>/dev/null' \
> +        -e 's|words\[COMP_CWORD\]="$2"|local _cur="''${COMP_LINE:0:''${COMP_POINT}}"; _cur="''${_cur##* }"; words[COMP_CWORD]="''${_cur}"|') \

i'd rather have this be a `substituteInPlace` instead of cursed sed regex
i don't think `substituteInPlace` works for the first expression tho
