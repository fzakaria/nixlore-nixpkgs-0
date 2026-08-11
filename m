From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yet-another-cloudwatch-exporter: init at 0.67.0
Date: Tue, 11 Aug 2026 15:34:09 +0000
Message-ID: <547172.rc3759369463@nixpkgs.nixlore.dev>
In-Reply-To: <547172.patch.dde5a19ff85b@nixpkgs.nixlore.dev>
References: <547172@nixpkgs.nixlore.dev> <547172.patch.dde5a19ff85b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547172#discussion_r3759369463
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ye/yet-another-cloudwatch-exporter/package.nix b/pkgs/by-name/ye/yet-another-cloudwatch-exporter/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  vendorHash = "sha256-0wHvXiYQGYU89SSOEBxiSC0CLGwOfN2Dzn8WeEBLYFk=";
> +
> +  subPackages = [ "cmd/yace" ];
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/prometheus/common/version.Version=${finalAttrs.version}"

(Optional)

There are other flags they set

https://github.com/prometheus-community/yet-another-cloudwatch-exporter/blob/6f60a3e2e77bd60e6bef77dc4b2fedba2a86630a/.promu.yml#L11-L15

We can hardcode `Branch` as `master` and `BuildUser` we can just make up as `nixbld@nixpkgs`

For `Date` we can either hardcode as `19700101-00:00:00` or leverage the `SOURCE_DATE_EPOCH` pattern to take the date of the latest commit
`Commit` we can't put anything outside of grabbing `COMMIT`
If you want to grab the actual `COMMIT` and also `SOURCE_DATE_EPOCH` look at the pattern used by [`grype`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/gr/grype/package.nix#L25-L34) (see also L72-73)
You will need to change the `date` format a tiny bit
