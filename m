From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.fetchCargoVendor: set a custom User-Agent
Date: Thu, 23 Apr 2026 14:34:39 +0000
Message-ID: <512735.rc3131585992@nixpkgs.nixlore.dev>
In-Reply-To: <512735.patch.46c595257818@nixpkgs.nixlore.dev>
References: <512735@nixpkgs.nixlore.dev> <512735.patch.46c595257818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512735#discussion_r3131585992
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util-v2.py b/pkgs/build-support/rust/fetch-cargo-vendor-util-v2.py
> @@ -0,0 +1,416 @@
> +import functools

```
diff pkgs/build-support/rust/fetch-cargo-vendor-util.py pkgs/build-support/rust/fetch-cargo-vendor-util-v2.py
42a43
>     session.headers["User-Agent"] = "nixpkgs fetchCargoVendor/2 (https://github.com/NixOS/nixpkgs)"
71c72,74
<     return f"https://crates.io/api/v1/crates/{pkg["name"]}/{pkg["version"]}/download"
---
>     # Use static.crates.io (CDN) instead of crates.io/api to avoid the 1 req/sec
>     # rate limit on the API servers.
>     return f"https://static.crates.io/crates/{pkg["name"]}/{pkg["version"]}/download"
```
