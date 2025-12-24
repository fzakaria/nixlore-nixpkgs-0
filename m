From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-init: read required data from boot.json
Date: Wed, 24 Dec 2025 13:55:27 +0000
Message-ID: <473273.rc2645737860@nixpkgs.nixlore.dev>
In-Reply-To: <473273.patch.b5bb5d22da42@nixpkgs.nixlore.dev>
References: <473273@nixpkgs.nixlore.dev> <473273.patch.b5bb5d22da42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473273#discussion_r2645737860
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-init/src/config.rs b/pkgs/by-name/ni/nixos-init/src/config.rs
> @@ -1,43 +1,44 @@
> [...]
> +        {
> +            anyhow::bail!("The metadata file '{}' does not exist", metadata.display());
> +        }
> 
> -/// Read an optional environment variable
> -fn optional(key: &str) -> Option<String> {
> -    env::var(key).ok()
> +        let reader = BufReader::new(File::open(metadata).context("Failed to open metadata file")?);

Microoptimization:

Counterintuitively, reading JSON from a reader (even if buffered) is quite slow:

> Note that counter to intuition, this function is usually slower than reading a file completely into memory and then applying [from_str](https://docs.rs/serde_json/latest/serde_json/fn.from_str.html) or [from_slice](https://docs.rs/serde_json/latest/serde_json/fn.from_slice.html) on it. See [issue #160](https://github.com/serde-rs/json/issues/160).

From https://docs.rs/serde_json/latest/serde_json/fn.from_reader.html

Ideally, you'd call `fs::read` on the file and then `from_slice` on the resulting vec.
