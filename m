From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-init: read required data from boot.json
Date: Sat, 24 Jan 2026 23:14:40 +0000
Message-ID: <473273.rc2724694145@nixpkgs.nixlore.dev>
In-Reply-To: <473273.patch.b5bb5d22da42@nixpkgs.nixlore.dev>
References: <473273@nixpkgs.nixlore.dev> <473273.patch.b5bb5d22da42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473273#discussion_r2724694145
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-init/src/config.rs b/pkgs/by-name/ni/nixos-init/src/config.rs
> @@ -1,43 +1,37 @@
> [...]
> -fn required(key: &str) -> Result<String> {
> -    env::var(key).with_context(|| format!("Failed to read {key} from environment"))
> -}
> +        let config = boot_json
> +            .extensions
> +            .get("org.nixos.nixos-init.v1")
> +            .ok_or(anyhow!("Failed to read nixos-init bootspec extension"))
> +            .and_then(|v| serde_json::from_value(v.clone()).map_err(|e| anyhow!(e)))?;

nit: we can also use `.context()` here to make this easier to read.

```suggestion
            .get("org.nixos.nixos-init.v1")
            .context("Failed to extract nixos-init bootspec extension")
            .and_then(|v| serde_json::from_value(v.clone()).context("Failed to deserialize config"))?;
```
