From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makeScriptWriter: use structuredAttrs instead of passAsFile, enable strictDeps
Date: Wed, 10 Jun 2026 14:48:02 +0000
Message-ID: <498938.rc3389279057@nixpkgs.nixlore.dev>
In-Reply-To: <498938.rc3389149559@nixpkgs.nixlore.dev>
References: <498938@nixpkgs.nixlore.dev> <498938.rc3389149559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498938#discussion_r3389279057
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
> @@ -153,18 +141,27 @@ rec {
>              fi
>  
>              echo "#! $interpreterLine" > $out
> -            cat "$contentPath" >> $out
> +            ${
> +              if types.str.check content then ''printf "%s" "$content" >> $out'' else ''cat "$content" >> $out''

Actually, `content` itself can be a path, right, even without `passAsFile` - which is the check in nix code. In that case we'd need to `cat $content` so we'd need a mix of both your suggestions.

Also, just to be sure, `test` is a shell builtin as well as `printf`, so it is actually safe to test potentially large strings, right (in case `content` is actual content)?
