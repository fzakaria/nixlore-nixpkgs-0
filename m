From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser{,-bin}: rename old pkg, build from source
Date: Wed, 25 Mar 2026 23:25:02 +0000
Message-ID: <503470.rc2991630879@nixpkgs.nixlore.dev>
In-Reply-To: <503470.patch.793131bb17e9@nixpkgs.nixlore.dev>
References: <503470@nixpkgs.nixlore.dev> <503470.patch.793131bb17e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503470#discussion_r2991630879
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mullvad-browser-unwrapped/package.nix b/pkgs/by-name/mu/mullvad-browser-unwrapped/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +    ];
> +    hash = "sha256-hdilSmsD8DSSvY4R7iixFhgl7putQiFl85qqyJG6PjM=";
> +  };
> +in
> +(
> +  (buildMozillaMach {
> +    pname = "mullvad-browser";
> +    inherit version src;

```suggestion
    inherit src;
    version = "140.9.0esr";
    packageVersion = version;
```

I'm pretty sure this is necessary to make sure `buildMozillaMach` does all the right things.
