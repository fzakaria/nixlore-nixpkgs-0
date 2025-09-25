From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradience: drop
Date: Thu, 25 Sep 2025 09:03:17 +0000
Message-ID: <444765.rc2378348043@nixpkgs.nixlore.dev>
In-Reply-To: <444765.patch.966679c1987c@nixpkgs.nixlore.dev>
References: <444765@nixpkgs.nixlore.dev> <444765.patch.966679c1987c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444765#discussion_r2378348043
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1110,10 +1106,15 @@ mapAliases {
> [...]
> +  grafana-agent = throw "'grafana-agent' has been removed, as it only works with an EOL compiler and will become EOL during the 25.05 release. Consider migrating to 'grafana-alloy' instead"; # Added 2025-04-02
> +  graphite-kde-theme = throw "'graphite-kde-theme' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
>    gr-framework = throw "gr-framework has been removed, as it was broken"; # Added 2025-08-25
>    graalvmCEPackages = graalvmPackages; # Added 2024-08-10
>    graalvm-ce = graalvmPackages.graalvm-ce; # Added 2024-08-10
>    graalvm-oracle = graalvmPackages.graalvm-oracle; # Added 2024-12-17
> +  gradience = throw "`gradience` has been removed because it was archived upstream."; # Added 2025-09-20
>    grafana_reporter = grafana-reporter; # Added 2024-06-09

So... *if* you're moving `graXXX` aliases around, then the order should be at least correct afterwards, right?

I see:
```
graXXX
gr-framework
graYYY
```

Also the `YYY` part includes `graal` which seems like it should come before all these `XXX, right?
