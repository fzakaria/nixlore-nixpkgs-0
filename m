From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] adapta-gtk-theme: revert removal and remove gtk2
Date: Mon, 03 Aug 2026 06:07:23 +0000
Message-ID: <548594.rc3701675789@nixpkgs.nixlore.dev>
In-Reply-To: <548594.patch.1f60fb9e5a12@nixpkgs.nixlore.dev>
References: <548594@nixpkgs.nixlore.dev> <548594.patch.1f60fb9e5a12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548594#discussion_r3701675789
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adapta-gtk-theme/package.nix b/pkgs/by-name/ad/adapta-gtk-theme/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  meta = {
> +    description = "Adaptive GTK theme based on Material Design Guidelines";
> +    homepage = "https://github.com/adapta-project/adapta-gtk-theme";
> +    license = with lib.licenses; [
> +      gpl2
> +      cc-by-sa-30
> +    ];

```suggestion
    license =
      with lib.licenses;
      AND [
        gpl2
        cc-by-sa-30
      ];
```

It's also helpful to indicate which licenses apply to which files. This also looks like it could be a problem in that it's mixing two incompatible licenses? Might be worth checking with upstream, or we might need to split the stuff using the two licenses into two packages so we're not distributing it mixed.
