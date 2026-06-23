From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reapply "pkgs-lib/formats: Use .attrs.json directly for TOML"
Date: Tue, 23 Jun 2026 15:12:51 +0000
Message-ID: <534615.rc3460820764@nixpkgs.nixlore.dev>
In-Reply-To: <534615.patch.f995f8cca862@nixpkgs.nixlore.dev>
References: <534615@nixpkgs.nixlore.dev> <534615.patch.f995f8cca862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534615#discussion_r3460820764
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats/json2x/src/main.rs b/pkgs/pkgs-lib/formats/json2x/src/main.rs
> @@ -29,16 +32,27 @@ enum Format {
> [...]
>          .with_context(|| format!("failed to parse {}", args.input.display()))?;
> +    let output_value = if let Some(unwrap_key) = args.unwrap {
> +        parsed_json
> +            .as_object()
> +            .ok_or_else(|| anyhow::anyhow!("{} does not contain an object", args.input.display()))?
> +            .get(&unwrap_key)
> +            // The key is missing from structured attrs when the value is null, treat missing value as Value::Null.
> +            .unwrap_or(&serde_json::Value::Null)

:+1:
