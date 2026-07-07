From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caesura: 0.27.2 -> 0.31.0
Date: Tue, 07 Jul 2026 11:59:43 +0000
Message-ID: <535791.rc3536217702@nixpkgs.nixlore.dev>
In-Reply-To: <535791.rc3485614094@nixpkgs.nixlore.dev>
References: <535791@nixpkgs.nixlore.dev> <535791.rc3485614094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535791#discussion_r3536217702
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caesura/package.nix b/pkgs/by-name/ca/caesura/package.nix
> @@ -16,32 +17,44 @@ let
> [...]
> +            actual_image.width = stored_image.width;
> +            actual_image.height = stored_image.height;
> +        }
> +        if let (Some(actual_audio), Some(stored_audio)) = (&mut actual.audio, &stored.audio) {'
>    '';
>  
>    preCheck = ''
> +    export HOME=$TMPDIR

Done, thanks! Switched this to `writableTmpDirAsHomeHook`.
