From: "tirimia" <tirimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotlin-lsp: init at 0.253.10629
Date: Wed, 27 Aug 2025 08:26:47 +0000
Message-ID: <435169.rc2303248663@nixpkgs.nixlore.dev>
In-Reply-To: <435169.patch.8713d58358e2@nixpkgs.nixlore.dev>
References: <435169@nixpkgs.nixlore.dev> <435169.patch.8713d58358e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435169#discussion_r2303248663
X-GitHub-Login: tirimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kotlin-lsp/package.nix b/pkgs/by-name/ko/kotlin-lsp/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    makeWrapper
> +  ];
> +
> +  postFixup = ''
> +    wrapProgram "$out/bin/kotlin-lsp" --set JAVA_HOME ${openjdk} --prefix PATH : ${
> +      lib.strings.makeBinPath [
> +        openjdk
> +        maven

Given that currently the kotlin-lsp [only supports Gradle](https://github.com/Kotlin/kotlin-lsp/blob/3614c70ab5379d3c678926795a6a186b02c5c896/README.md?plain=1#L38), does it make sense to add `maven` to this recipe?

If you want to hard-code it, I'd suggest adding `gradle` instead, or if you want to future-proof it, make this recipe a function that takes a build tool of your choosing to build the derivation, defaulting to `gradle`.
