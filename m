From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.fetchCargoVendor: set a custom User-Agent
Date: Thu, 23 Apr 2026 21:20:10 +0000
Message-ID: <512735.rc3133918563@nixpkgs.nixlore.dev>
In-Reply-To: <512735.rc3131588404@nixpkgs.nixlore.dev>
References: <512735@nixpkgs.nixlore.dev> <512735.rc3131588404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512735#discussion_r3133918563
X-GitHub-Login: emilazy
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

Replacing the repository URL with an issue URL for reports that the relevant parties can subscribe to and reporters can link their new issues in seems like a good idea to me.
