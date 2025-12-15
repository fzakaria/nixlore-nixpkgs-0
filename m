From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gopass: 1.16.0 -> 1.16.1, modernize
Date: Mon, 15 Dec 2025 13:22:27 +0000
Message-ID: <470593.rc2619419598@nixpkgs.nixlore.dev>
In-Reply-To: <470593.rc2617355007@nixpkgs.nixlore.dev>
References: <470593@nixpkgs.nixlore.dev> <470593.rc2617355007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470593#discussion_r2619419598
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-credential-gopass/package.nix b/pkgs/by-name/gi/git-credential-gopass/package.nix
> @@ -21,7 +23,14 @@ buildGoModule (finalAttrs: {
> [...]
> +  nativeBuildInputs = [
> +    makeWrapper
> +    writableTmpDirAsHomeHook
> +  ];
> +
> +  buildInputs = [
> +    gopass
> +  ];

> IIUC, `gopass` is a runtime dep of the wrapped executable, so putting it in `buildInputs` ensures the reference is captured in the output closure.

Here OTH it is a bit different. Technically you should know there's no difference with `gopass` in `buildInputs` or not, and it doesn't make a difference in terms of output/ build closure size.
