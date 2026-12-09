From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switchable-system: move switch inhibitors to Rust
Date: Wed, 09 Dec 2026 23:44:11 +0000
Message-ID: <599980.rc4865382868@nixpkgs.nixlore.dev>
In-Reply-To: <599980.rc4864546496@nixpkgs.nixlore.dev>
References: <599980@nixpkgs.nixlore.dev> <599980.rc4864546496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599980#discussion_r4865382868
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
> @@ -230,6 +230,69 @@ fn parse_os_release() -> Result<HashMap<String, String>> {
> [...]
> +fn read_inhibitors(toplevel: &Path) -> Result<BTreeMap<String, String>> {
> +    let path = toplevel.join("switch-inhibitors");
> +    let display = path.display();
> +
> +    let contents = match std::fs::read_to_string(&path) {
> +        Ok(contents) => contents,
> +        Err(error) if error.kind() == ErrorKind::NotFound => return Ok(BTreeMap::new()),
> +        Err(error) => return Err(error).with_context(|| format!("Failed to read {display}")),

`anyhow::Context` already prints the underlying error, so this just adds a minimal header to it.

Will look like:

```
Error: Failed to read /run/current-system/switch-inhibitors

Caused by:
    Permission denied (os error 13)
```
