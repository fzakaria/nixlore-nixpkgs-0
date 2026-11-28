From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] limine-install-ng: init at 0.1.0
Date: Sat, 28 Nov 2026 08:29:48 +0000
Message-ID: <589509.rc4726209232@nixpkgs.nixlore.dev>
In-Reply-To: <589509.rc4726195906@nixpkgs.nixlore.dev>
References: <589509@nixpkgs.nixlore.dev> <589509.rc4726195906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589509#discussion_r4726209232
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limine-install-ng/src/config.rs b/pkgs/by-name/li/limine-install-ng/src/config.rs
> @@ -0,0 +1,80 @@
> [...]
> +use std::collections::BTreeMap;
> +use std::path::{Path, PathBuf};
> +
> +use anyhow::{Context, Result};
> +use serde::Deserialize;
> +
> +#[derive(Debug, Deserialize)]
> +#[serde(rename_all = "camelCase")]

Since we currently need to support both py and rs implementations, I think we should adopt a "best-effort" approach here, furthermore, we must ensure compatibility with legacy generations
