From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib/hocon: use structuredAttrs instead of passAsFile
Date: Mon, 15 Jun 2026 16:31:58 +0000
Message-ID: <530354.rc3415028439@nixpkgs.nixlore.dev>
In-Reply-To: <530354.patch.5cb5028d2d2b@nixpkgs.nixlore.dev>
References: <530354@nixpkgs.nixlore.dev> <530354.patch.5cb5028d2d2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530354#discussion_r3415028439
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats/hocon/default.nix b/pkgs/pkgs-lib/formats/hocon/default.nix
> @@ -140,20 +140,19 @@ in
> [...]
> -              passAsFile = [ "json" ];
> 
>                strictDeps = true;
>                nativeBuildInputs = [ hocon-generator ];
>                buildPhase = ''
>                  runHook preBuild
> -                hocon-generator < $jsonPath > output.conf
> +                printf "%s" "$json" | hocon-generator > output.conf


Nitty style question: would it make sense to use a here-string here?
```suggestion
                hocon-generator > output.conf <<<"$json"
```
Since the drv-builder is Bash, `<<<` should be equivalent here. It seems a bit clearer when the intent is simply to pass a variable's contents directly to a program's stdin.
