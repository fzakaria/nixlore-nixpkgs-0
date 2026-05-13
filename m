From: "alexma233" <alexma233@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] composia: init at 0.4.0
Date: Wed, 13 May 2026 09:30:57 +0000
Message-ID: <515061.rc3233043304@nixpkgs.nixlore.dev>
In-Reply-To: <515061.rc3231675103@nixpkgs.nixlore.dev>
References: <515061@nixpkgs.nixlore.dev> <515061.rc3231675103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515061#discussion_r3233043304
X-GitHub-Login: alexma233
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/composia/package.nix b/pkgs/by-name/co/composia/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    repo = "composia";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-h5Smj0C+6ysO8Iwh0owkdo0FCkBgkKlxpBlCdMftkhw=";
> +  };
> +
> +  vendorHash = "sha256-mLhKepFDJSaaRL1HV+Uf3gcFPS/YZrHL8z8Qw3zd6es=";
> +
> +  subPackages = "cmd/composia cmd/composia-controller cmd/composia-agent";

> Please make this into a list of strings instead of a single string.

Thanks! I tried changing `subPackages` to a list of strings while keeping `__structuredAttrs = true`, but this currently only builds the first binary.

It looks like this comes from `buildGoModule`: with structured attrs enabled, `subPackages` is exposed to the builder as a Bash array, while the current build phase reads `$subPackages` as a space-separated shell string.

In this package that means only `cmd/composia` gets built, while `cmd/composia-controller` and `cmd/composia-agent` are skipped.

Would you prefer that I:
1. keep the string form here for now,
2. add a local workaround to convert the list back into the string format expected by `buildGoModule`, or
3. open/fix this in `buildGoModule` separately?
