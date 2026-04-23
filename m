From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.fetchCargoVendor: set a custom User-Agent
Date: Thu, 23 Apr 2026 14:35:09 +0000
Message-ID: <512735.rc3131588404@nixpkgs.nixlore.dev>
In-Reply-To: <512735.patch.46c595257818@nixpkgs.nixlore.dev>
References: <512735@nixpkgs.nixlore.dev> <512735.patch.46c595257818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512735#discussion_r3131588404
X-GitHub-Login: andresilva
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

Maybe we can create an issue on nixpkgs for reports and just link to it here? WDYT @emilazy?
