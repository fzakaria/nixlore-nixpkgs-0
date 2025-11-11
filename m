From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-web-unwrapped: override jitsi-meet known vulnerabilities
Date: Tue, 11 Nov 2025 13:25:35 +0000
Message-ID: <460637.rc2514230862@nixpkgs.nixlore.dev>
In-Reply-To: <460637.patch.dad40c7ba27f@nixpkgs.nixlore.dev>
References: <460637@nixpkgs.nixlore.dev> <460637.patch.dad40c7ba27f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460637#discussion_r2514230862
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/element-web-unwrapped/package.nix b/pkgs/by-name/el/element-web-unwrapped/package.nix
> @@ -15,6 +15,14 @@ let
> [...]
>      disable_guests = true; # disable automatic guest account registration at matrix.org
>    };
> +  # Element does not use libolm's code in jitsi-meet, so do not inherit its knownVulnerabilities.
> +  # https://github.com/NixOS/nixpkgs/pull/334638
> +  # See also: https://github.com/NixOS/nixpkgs/pull/426541#issuecomment-3515192757
> +  jitsi-meet-override = jitsi-meet.overrideAttrs (
> +    finalAttrs: previousAttrs: {
> +      meta.knownVulnerabilities = [ ];

I think it should actually be:

```suggestion
      inherit (previousAttrs) meta // { knownVulnerabilities = [ ]; }
```

And also we should be able to remove `finalAttrs` to make linters happier by not having this unnecessary argument.
