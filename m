From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gate12: add build options, add mrtnvgr to maintainers
Date: Wed, 03 Dec 2025 17:38:43 +0000
Message-ID: <460260.rc2586047434@nixpkgs.nixlore.dev>
In-Reply-To: <460260.patch.a6aeea504d55@nixpkgs.nixlore.dev>
References: <460260@nixpkgs.nixlore.dev> <460260.patch.a6aeea504d55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460260#discussion_r2586047434
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gate12/package.nix b/pkgs/by-name/ga/gate12/package.nix
> @@ -0,0 +1,151 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Envelope generator for gate/volume control";
> +    homepage = "https://github.com/tiagolr/gate12";
> +    platforms = [ "x86_64-linux" ];

```suggestion
    platforms = lib.platforms.linux;
```

Unless GATE-12 specifically does not work on other architectures?

[ripplerx](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ri/ripplerx/package.nix#L118), which is also JUCE-based, allows all Linux platforms.
