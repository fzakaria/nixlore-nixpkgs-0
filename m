From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protopedal: init at 2.5
Date: Tue, 12 Aug 2025 23:45:08 +0000
Message-ID: <432559.rc2271619778@nixpkgs.nixlore.dev>
In-Reply-To: <432559.patch.c70771cc5fa6@nixpkgs.nixlore.dev>
References: <432559@nixpkgs.nixlore.dev> <432559.patch.c70771cc5fa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432559#discussion_r2271619778
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protopedal/package.nix b/pkgs/by-name/pr/protopedal/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +      Helps with wheel and pedal detection by creating virtual devices
> +      with extended capabilities. Facilitates merging devices, range
> +      adjustments, custom curves, button to axis and axis to button
> +      mappings.
> +    '';
> +    license = lib.licenses.eupl12;
> +    homepage = "https://gitlab.com/openirseny/protopedal";
> +    platforms = lib.platforms.all;

```suggestion
    platforms = lib.platforms.all;
    badPlatforms = lib.platforms.darwin;
```

Doesn't build for Darwin, so let's mark it as `badPlatforms` for right now.
