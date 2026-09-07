From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/opentelemetry-collector: validate configs built from settings
Date: Mon, 07 Sep 2026 16:21:17 +0000
Message-ID: <559055.rc3951370826@nixpkgs.nixlore.dev>
In-Reply-To: <559055.patch.5024509228f6@nixpkgs.nixlore.dev>
References: <559055@nixpkgs.nixlore.dev> <559055.patch.5024509228f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559055#discussion_r3951370826
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/opentelemetry-collector.nix b/nixos/modules/services/monitoring/opentelemetry-collector.nix
> @@ -60,12 +62,39 @@ in
> [...]
> +        Note: `::` separates path elements, because component names may
> +        themselves contain `.` and `/`.
> +      '';
> +    };
> +  };
> +
> +  options.system.build.opentelemetryCollectorConfig = mkOption {
> +    type = types.package;

```suggestion
    type = types.path;
```
