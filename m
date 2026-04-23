From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.fetchCargoVendor: set a custom User-Agent
Date: Thu, 23 Apr 2026 16:37:00 +0000
Message-ID: <512735.rc3132309303@nixpkgs.nixlore.dev>
In-Reply-To: <512735.rc3131588404@nixpkgs.nixlore.dev>
References: <512735@nixpkgs.nixlore.dev> <512735.rc3131588404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512735#discussion_r3132309303
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util-v2.py b/pkgs/build-support/rust/fetch-cargo-vendor-util-v2.py
> @@ -0,0 +1,416 @@
> [...]
> +def create_http_session() -> requests.Session:
> +    retries = Retry(
> +        total=5,
> +        backoff_factor=0.5,
> +        status_forcelist=[500, 502, 503, 504]
> +    )
> +    session = requests.Session()
> +    session.headers["User-Agent"] = "nixpkgs fetchCargoVendor/2 (https://github.com/NixOS/nixpkgs)"

The UA is technically valid but parses oddly against [RFC 9110 section 10.1.5](https://www.rfc-editor.org/rfc/rfc9110.html#name-user-agent).

The current format is parsed as two separate products: `nixpkgs` with no version, and `fetchCargoVendor/2`, rather than one. Replacing the space with a dash would combine them into a single product token, something like this: `nixpkgs-fetchCargoVendor/2 (...)`.

We should revisit this when we do the cleanup on staging with proper separation between the FOD stage and the input-addressed stage.

This is just a suggestion though, and not meant to block if this needs to land fast (since rust builds are currently broken).
