From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runs-on-cli: init at 3.6.2
Date: Fri, 13 Nov 2026 22:09:15 +0000
Message-ID: <587508.rc4569216803@nixpkgs.nixlore.dev>
In-Reply-To: <587508.patch.d25b2237ddce@nixpkgs.nixlore.dev>
References: <587508@nixpkgs.nixlore.dev> <587508.patch.d25b2237ddce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587508#discussion_r4569216803
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/runs-on-cli/package.nix b/pkgs/by-name/ru/runs-on-cli/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  vendorHash = "sha256-8S/peKk4MjBAWz+S24Y/2hXTjQXt2c0hxfG2FOK0iXQ=";
> +
> +  # Test spins up an httptest server, which needs a loopback bind
> +  __darwinAllowLocalNetworking = true;
> +
> +  ldflags = [
> +    "-s"
> +    "-w"

```suggestion
```

These are unneeded, the nix build go module handles stripping, furthermore adding this doesn't give the end user the option to disable stripping
