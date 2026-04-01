From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yb: 0.1.0 -> 0.4.2, rewrite in Rust
Date: Wed, 01 Apr 2026 11:13:44 +0000
Message-ID: <504327.rc3021410878@nixpkgs.nixlore.dev>
In-Reply-To: <504327.rc3020669736@nixpkgs.nixlore.dev>
References: <504327@nixpkgs.nixlore.dev> <504327.rc3020669736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504327#discussion_r3021410878
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yb/yb/package.nix b/pkgs/by-name/yb/yb/package.nix
> @@ -1,94 +1,206 @@
> [...]
> 
> +  buildInputs = [ pcsclite ];
> +
> +  postInstall = ''
> +    # Shell completions (generated at runtime via clap_complete).
> +    installShellCompletion --cmd yb \
> +      --bash <(YB_COMPLETE=bash $out/bin/yb | sed \
> +        -e '/^\s*) )$/a\    compopt -o filenames 2>/dev/null' \

actually this is bullshit
```sh
$ echo "   " | sed 's|\s|-|g'
---
$ realpath $(which sed)
/nix/store/jpsqy47rdl0j0dvyyzb4kw8gqajw8nx0-gnused-4.9/bin/sed
```

`[[:space:]]` seems to work too tho
```sh
$ echo "   " | sed 's|[[:space:]]|-|g'
---
```
