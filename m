From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] intel-oneapi.{base,hpc}: init at 2025.2.1.44
Date: Sun, 12 Oct 2025 02:43:37 +0000
Message-ID: <448561.rc2423296279@nixpkgs.nixlore.dev>
In-Reply-To: <448561.patch.977fa287f1b7@nixpkgs.nixlore.dev>
References: <448561@nixpkgs.nixlore.dev> <448561.patch.977fa287f1b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448561#discussion_r2423296279
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/intel-oneapi/base.nix b/pkgs/development/libraries/intel-oneapi/base.nix
> @@ -0,0 +1,254 @@
> [...]
> +  versionMajor = "2";
> +  versionMinor = "1";
> +  versionRel = "44";
> +
> +  inherit components;
> +
> +  # Figured out by looking at autoPatchelfHook failure output
> +  depsByComponent = rec {

> [!NOTE]
> This is a non-blocking review comment.

`rec` is an anti-pattern; indirect through `finalAttrs` to allow overriding attributes to work as expected.
