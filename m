From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yet-another-cloudwatch-exporter: init at 0.67.0
Date: Thu, 30 Jul 2026 22:09:44 +0000
Message-ID: <547172.rc3686584996@nixpkgs.nixlore.dev>
In-Reply-To: <547172.patch.dde5a19ff85b@nixpkgs.nixlore.dev>
References: <547172@nixpkgs.nixlore.dev> <547172.patch.dde5a19ff85b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547172#discussion_r3686584996
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ye/yet-another-cloudwatch-exporter/package.nix b/pkgs/by-name/ye/yet-another-cloudwatch-exporter/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  version = "0.67.0";
> +
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "nerdswords";
> +    repo = "yet-another-cloudwatch-exporter";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
Edit: Thanks for addressing this. I'm now seeing its your first contribution, which means I need to explain myself- if there's a tagged version, we always try to use `tag` instead of `rev`.  Sometimes it can't be helped, but in cases like this one, we try to use `tag`.
