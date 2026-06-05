From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib/formats: Use .attrs.json directly for TOML
Date: Fri, 05 Jun 2026 13:48:00 +0000
Message-ID: <528060.rc3363066676@nixpkgs.nixlore.dev>
In-Reply-To: <528060.rc3358745413@nixpkgs.nixlore.dev>
References: <528060@nixpkgs.nixlore.dev> <528060.rc3358745413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528060#discussion_r3363066676
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats/json2x/src/main.rs b/pkgs/pkgs-lib/formats/json2x/src/main.rs
> @@ -31,14 +34,21 @@ fn main() -> anyhow::Result<()> {
> [...]
> +    let mut input: &serde_json::Value = &serde_json::from_str(&input)
>          .with_context(|| format!("failed to parse {}", args.input.display()))?;
> +    if let Some(unwrap_key) = args.unwrap {
> +        input = input
> +            .as_object()
> +            .ok_or_else(|| anyhow::anyhow!("{} does not contain an object", args.input.display()))?
> +            .get(&unwrap_key)
> +            .ok_or_else(|| anyhow::anyhow!("{} attribute doesn't exist", unwrap_key))?;

Sure, used the second one.
