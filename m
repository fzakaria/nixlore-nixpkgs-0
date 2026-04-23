From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.fetchCargoVendor: set a custom User-Agent
Date: Thu, 23 Apr 2026 13:33:40 +0000
Message-ID: <512735.rc3131166961@nixpkgs.nixlore.dev>
In-Reply-To: <512735.rc3131155996@nixpkgs.nixlore.dev>
References: <512735@nixpkgs.nixlore.dev> <512735.rc3131155996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512735#discussion_r3131166961
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util.py b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
> @@ -40,6 +40,8 @@ def create_http_session() -> requests.Session:
>          status_forcelist=[500, 502, 503, 504]
>      )
>      session = requests.Session()
> +    # crates.io blocks the default python-requests/<version> User-Agent
> +    session.headers["User-Agent"] = "nixpkgs fetchCargoVendor (https://github.com/NixOS/nixpkgs)"

Also I think it would be a good idea to include some kind of version information here. That could be a manual integer specific to `fetchCargoVendor` for now as including the Nixpkgs version info would require the split Toma mentioned (so that release manager tasks don't go to `staging`).
