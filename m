From: "Bad3r" <Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentelemetry-collector-{builder,releases}: 0.155.0 -> 0.164.0
Date: Thu, 12 Nov 2026 11:17:51 +0000
Message-ID: <581121.rc4549685885@nixpkgs.nixlore.dev>
In-Reply-To: <581121.patch.3066df7b1737@nixpkgs.nixlore.dev>
References: <581121@nixpkgs.nixlore.dev> <581121.patch.3066df7b1737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581121#discussion_r4549685885
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/opentelemetry-collector/releases.nix b/pkgs/tools/misc/opentelemetry-collector/releases.nix
> @@ -62,13 +66,24 @@ let
>        '';
>  
>        buildPhase = ''
> +        # Fetches the OBI source that otelcol-contrib replaces into internal/obi-src;

why not use fetchFromGitHub with a post hook to replace the path?

```nix
src = fetchFromGitHub {
  owner = "example";
  repo = "example-tool";
  rev = "v${version}";     # or tag = "v${version}"
  hash = pin.srcHash;      # "sha256-…", never the old sha256 = "…" form
};
```
