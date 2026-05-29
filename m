From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-switch: init at 3.15.0
Date: Fri, 29 May 2026 22:37:39 +0000
Message-ID: <524489.rc3327240737@nixpkgs.nixlore.dev>
In-Reply-To: <524489.patch.9e7f02648690@nixpkgs.nixlore.dev>
References: <524489@nixpkgs.nixlore.dev> <524489.patch.9e7f02648690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524489#discussion_r3327240737
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cc-switch/package.nix b/pkgs/by-name/cc/cc-switch/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +      src
> +      ;
> +    pnpm = pnpm_10;
> +    fetcherVersion = 3;
> +    hash = "sha256-Vs+/KLICqciF7dnC3iRH9TFzNCtXDgOkWFPLxdwA0rE=";
> +  };
> +
> +  postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''

```suggestion
  postPatch = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
```

Sorry, missed this one!
