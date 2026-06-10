From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makeScriptWriter: use structuredAttrs instead of passAsFile, enable strictDeps
Date: Wed, 10 Jun 2026 14:44:24 +0000
Message-ID: <498938.rc3389252275@nixpkgs.nixlore.dev>
In-Reply-To: <498938.rc3389149559@nixpkgs.nixlore.dev>
References: <498938@nixpkgs.nixlore.dev> <498938.rc3389149559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498938#discussion_r3389252275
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

No particularly good reason I suppose - lifting the original `types.str.check content` check and following the `optionalString` bit below. Started a test with your (second) suggestion (dotnet build takes ages).

I'm not sure how generic we have to be regarding the `check` bit, the code now potentially writes a second file, but we could also set `contentPath=$out` (or maybe leave it out altogether as I mentioned). The way `${check} $out` is called suggests `check` is expected to be just a single command running on the output file without much logic.
