From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfetch: 0-unstable-2024-02-02 -> 0-unstable-2024-12-15
Date: Tue, 11 Aug 2026 19:53:06 +0000
Message-ID: <549380.rc3761233591@nixpkgs.nixlore.dev>
In-Reply-To: <549380.patch.e8fe92da9420@nixpkgs.nixlore.dev>
References: <549380@nixpkgs.nixlore.dev> <549380.patch.e8fe92da9420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549380#discussion_r3761233591
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ip/ipfetch/package.nix b/pkgs/by-name/ip/ipfetch/package.nix
> @@ -9,31 +9,30 @@
> [...]
>    nativeBuildInputs = [ makeWrapper ];
> +
>    postPatch = ''
> -    patchShebangs --host ipfetch
> -    # Not only does `/usr` have to be replaced but also `/flags` needs to be added because with Nix the script is broken without this. The `/flags` is somehow not needed if you install via the install script in the source repository.
> -    substituteInPlace ./ipfetch --replace-fail /usr/share/ipfetch $out/usr/share/ipfetch/flags
> +    patchShebangs --host ipfetch-wget
> +    # original script just hard-coded "/usr/share/ipfetch/$flags", doing replace.

```suggestion
    # The original script hard-coded "/usr/share/ipfetch/$flags", doing replace.
```

I think the grammar is a bit clearer this way. Otherwise you could read it as "original script, just (we) hard-coded ..."
