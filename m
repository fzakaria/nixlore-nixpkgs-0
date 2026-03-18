From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rememory: init at 0.0.7
Date: Wed, 18 Mar 2026 17:03:06 +0000
Message-ID: <489136.rc2954929573@nixpkgs.nixlore.dev>
In-Reply-To: <489136.patch.e079dd013513@nixpkgs.nixlore.dev>
References: <489136@nixpkgs.nixlore.dev> <489136.patch.e079dd013513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489136#discussion_r2954929573
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rememory/package.nix b/pkgs/by-name/re/rememory/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-MI2ono5hcEm+4oXq1HvSoNOZc8ALMV00dyo7JK80dnM=";
> +  };
> +
> +  vendorHash = "sha256-/PnlHXAYlcR5jIKD5qwjKfv6/JldCXaorPSpW8GKXYo=";
> +  proxyVendor = true;
> +
> +  nativeBuildInputs = with pkgs; [

```suggestion
  nativeBuildInputs = [
```
Add the `esbuild` to the inputs directly and don't bring all `pkgs` into the derivation please.
