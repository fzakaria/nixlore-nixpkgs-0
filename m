From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostunnel: 1.8.4 -> 1.10.0
Date: Mon, 15 Jun 2026 21:51:10 +0000
Message-ID: <528177.rc3416783255@nixpkgs.nixlore.dev>
In-Reply-To: <528177.rc3416570363@nixpkgs.nixlore.dev>
References: <528177@nixpkgs.nixlore.dev> <528177.rc3416570363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528177#discussion_r3416783255
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostunnel/package.nix b/pkgs/by-name/gh/ghostunnel/package.nix
> @@ -9,16 +9,16 @@
> [...]
>      repo = "ghostunnel";
>      rev = "v${version}";
> -    hash = "sha256-NnRm1HEdfK6WI5ntilLSwdR2B5czG5CIcMFzl2TzEds=";
> +    hash = "sha256-BntQCauAgnaiNn31nrVEsHFvQv7zK6D0z/rInbCVTr0=";
>    };
>  
> -  vendorHash = "sha256-vP8OtjpYNMm1KkNfD3pmNrHh3HRy1GkzUbfLKWKhHbo=";
> +  vendorHash = null;

this change was introduced by the r-ryantm bot. i wasn't sure what it was about before but i've looked into it now.

it means that it will use the vendor directory in the repo instead of fetching deps based on go.mod. presumably this wasn't really intended, since we also have `deleteVendor = true`, but setting `vendorHash = ""` to try to get a real one fails:

```
ghostunnel> go: github.com/ghostunnel/ghostunnel imports
ghostunnel>     github.com/wrouesnel/go.connect-proxy-scheme imports
ghostunnel>     github.com/pkg/errors: github.com/deathowl/go-metrics-prometheus@v0.0.0-20221009205350-f2a1482ba35b requires
ghostunnel>     github.com/prometheus/client_golang@v1.1.0 requires
ghostunnel>     github.com/prometheus/common@v0.6.0 requires
ghostunnel>     github.com/pkg/errors@v0.8.0: missing go.sum entry for go.mod file; to add it:
ghostunnel>     go mod download github.com/pkg/errors
```

so i would guess this is why it made that change, because using the vendored sources does work, and having `vendorHash = null` causes the `deleteVendor` setting to be ignored.

i suppose we figure out a minimal patch to fix this, so we can continue fetching sources rather than relying on upstream to have them vendored
