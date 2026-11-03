From: "kaayzouee" <kaayzouee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: make reproducible
Date: Tue, 03 Nov 2026 14:03:05 +0000
Message-ID: <580430.rc4455709939@nixpkgs.nixlore.dev>
In-Reply-To: <580430.rc4455440095@nixpkgs.nixlore.dev>
References: <580430@nixpkgs.nixlore.dev> <580430.rc4455440095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580430#discussion_r4455709939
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

Hi, thank you for your review. I just checked the pkg. I do think you are actually right, moving the reproducibility fixes there makes sense since the timestamp and unordered-set issues are in ANTLR itself rather than in Ghidra. However, the existing `antlr3_5` package uses the pre-compiled `antlr-3.5.2-complete.jar`, while my derivation patches and re-compiles three Java classes from the Maven sources and then replaces them in `antlr-3.5.2.jar`. Simply adding the source patches to the existing derivation wouldn't affect the pre-compiled JAR. I will try my best to adapt the class replacement to the existing package and then test it before submitting!
