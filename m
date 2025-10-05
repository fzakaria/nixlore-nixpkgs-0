From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] Darwin stdenvBootstrap fixes 2025-10
Date: Sun, 05 Oct 2025 01:06:46 +0000
Message-ID: <448523.rc2404226508@nixpkgs.nixlore.dev>
In-Reply-To: <448523.rc2404224587@nixpkgs.nixlore.dev>
References: <448523@nixpkgs.nixlore.dev> <448523.rc2404224587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448523#discussion_r2404226508
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
> @@ -22,7 +22,7 @@
>    supportedSystems ? builtins.fromJSON (builtins.readFile ../../ci/supportedSystems.json),
>    # The platform triples for which we build bootstrap tools.
>    bootstrapConfigs ? [
> -    "aarch64-apple-darwin"
> +    "arm64-apple-darwin"

It seems like we're using `darwinArch` to turn `aarch64` -> `arm64` in some places, maybe we can clean those up in a followup if they were only needed due to this inconsistency.

```nix
  darwinArch = cpu: if cpu.name == "aarch64" then "arm64" else cpu.name;
```
