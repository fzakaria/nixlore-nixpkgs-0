From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin: strip signatures on darwin
Date: Tue, 04 Nov 2025 13:02:12 +0000
Message-ID: <457408.rc2490443918@nixpkgs.nixlore.dev>
In-Reply-To: <457408.patch.cdb0403552b0@nixpkgs.nixlore.dev>
References: <457408@nixpkgs.nixlore.dev> <457408.patch.cdb0403552b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457408#discussion_r2490443918
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -35,10 +35,20 @@
> [...]
> +  browser =
> +    # Wrapper breaks codesigning on macOS; though plugins that may require
> +    # original mozilla signature (like 1Password) won't work with signatures
> +    # stripped, at least the wrapped browser will launch.
> +    if isDarwin then
> +      browser_.overrideAttrs (oldAttrs: {
> +        dontFixup = false;
> +      })

What do you think about passing `toBeWrapped` as argument instead using `.override` and then whatever logic is necessary could live inside the `firefox-bin` derivation?
