From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib/formats: Use .attrs.json directly for TOML
Date: Thu, 04 Jun 2026 20:18:13 +0000
Message-ID: <528060.rc3358631042@nixpkgs.nixlore.dev>
In-Reply-To: <528060.patch.1cc9c0cf12ed@nixpkgs.nixlore.dev>
References: <528060@nixpkgs.nixlore.dev> <528060.patch.1cc9c0cf12ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528060#discussion_r3358631042
X-GitHub-Login: MattSturgeon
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

Minor readability suggestion: instead of a mutable `&Value` binding, I think this could continue the existing shadowing pattern:

```rust
let input = read_to_string(...)?;
let input: Value = serde_json::from_str(&input)?;
let input: &Value =
  if let Some(unwrap_key) = args.unwrap {
    ...
  } else {
    &input
  };
```

That avoids introducing mutability and makes it a little clearer that we're progressively transforming the same logical input.

Personally, if I were writing this from scratch, I'd probably use distinct names (e.g. `json`, `root`, and `value` or `input`) since the value changes type from `String` → `Value` → `&Value`, but I'm fine either way.
