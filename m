From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib/formats: Use .attrs.json directly for TOML
Date: Fri, 05 Jun 2026 13:47:43 +0000
Message-ID: <528060.rc3363064777@nixpkgs.nixlore.dev>
In-Reply-To: <528060.rc3358631042@nixpkgs.nixlore.dev>
References: <528060@nixpkgs.nixlore.dev> <528060.rc3358631042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528060#discussion_r3363064777
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats/json2x/src/main.rs b/pkgs/pkgs-lib/formats/json2x/src/main.rs
> @@ -31,14 +34,21 @@ fn main() -> anyhow::Result<()> {
> 
>      let input = read_to_string(&args.input)
>          .with_context(|| format!("failed to read {}", args.input.display()))?;
> -    let input: serde_json::Value = serde_json::from_str(&input)
> +    let mut input: &serde_json::Value = &serde_json::from_str(&input)

Sure, why not. Used a bit different names, I hope it's ok.
