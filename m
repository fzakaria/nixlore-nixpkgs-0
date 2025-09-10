From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: Make gccgo look like go
Date: Wed, 10 Sep 2025 14:47:40 +0000
Message-ID: <430137.rc2337021487@nixpkgs.nixlore.dev>
In-Reply-To: <430137.patch.335a0cc6465a@nixpkgs.nixlore.dev>
References: <430137@nixpkgs.nixlore.dev> <430137.patch.335a0cc6465a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430137#discussion_r2337021487
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -428,6 +428,13 @@ stdenvNoCC.mkDerivation {
>      inherit nixSupport;
>  
>      inherit defaultHardeningFlags;
> +  }
> +  // optionalAttrs cc.langGo or false {
> +    # So gccgo looks more like go

Maybe let's note "for buildGoModule" here?
