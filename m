From: "kaayzouee" <kaayzouee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: make reproducible
Date: Fri, 27 Nov 2026 09:33:55 +0000
Message-ID: <580430.rc4717726499@nixpkgs.nixlore.dev>
In-Reply-To: <580430.rc4455440095@nixpkgs.nixlore.dev>
References: <580430@nixpkgs.nixlore.dev> <580430.rc4455440095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580430#discussion_r4717726499
X-GitHub-Login: kaayzouee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghidra/antlr-reproducible.nix b/pkgs/by-name/gh/ghidra/antlr-reproducible.nix
> @@ -0,0 +1,120 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    openjdk
> +  ];
> +
> +  # ANTLR 3.5.2 embeds timestamps and iterates unordered sets in code generation.
> +  # Patch only the three affected classes; keep the rest of the JAR upstream.
> +  buildPhase = ''

Hi @roblabla! Could you do a quick review of #582738? Following your suggestion, I've moved the ANTLR reproducibility fixes into the `antlr3_5` package. All CI checks are passing, and I've already tested it on both x86_64-linux and aarch64-darwin. Your review would be really helpful especially since the current maintainer is stepping down. TYSM!
