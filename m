From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomat: init at 2.3.0
Date: Sat, 01 Nov 2025 06:57:32 +0000
Message-ID: <457284.rc2483162497@nixpkgs.nixlore.dev>
In-Reply-To: <457284.patch.25a6f9bfc3b9@nixpkgs.nixlore.dev>
References: <457284@nixpkgs.nixlore.dev> <457284.patch.25a6f9bfc3b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457284#discussion_r2483162497
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tomat/package.nix b/pkgs/by-name/to/tomat/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    alsa-lib
> +  ];
> +
> +  checkFlags = [
> +    # Skip tests that require access to file system locations not available during Nix builds

if they are asking for HOME, you can add `writableTmpDirAsHomeHook` to `nativeCheckInputs`
