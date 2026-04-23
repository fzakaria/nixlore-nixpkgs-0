From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.fetchCargoVendor: set a custom User-Agent
Date: Thu, 23 Apr 2026 21:19:13 +0000
Message-ID: <512735.rc3133912525@nixpkgs.nixlore.dev>
In-Reply-To: <512735.rc3131585992@nixpkgs.nixlore.dev>
References: <512735@nixpkgs.nixlore.dev> <512735.rc3131585992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512735#discussion_r3133912525
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util-v2.py b/pkgs/build-support/rust/fetch-cargo-vendor-util-v2.py
> @@ -0,0 +1,416 @@
> +import functools

I think we shouldn’t hardcode this:

> for completeness, the technically correct path for downloading crates is: load https://index.crates.io/config.json, look at the `dl` key in the JSON file, build the download URL via `{dl}/{name}/{version}/download`.

Let’s perhaps stick to the minimal change for now to reduce risk on unstable and 25.11 and unblock crates.io amins ASAP, and follow up with further improvements on `staging`? (Also, please split the copy into a separate commit to the other changes so that the diff is readable directly.)
