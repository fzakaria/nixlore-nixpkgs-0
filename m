From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] ffmpeg: enable MinGW cross-compilation
Date: Sat, 03 Jan 2026 21:26:28 +0000
Message-ID: <476638.rc2659159108@nixpkgs.nixlore.dev>
In-Reply-To: <476638.patch.5613ef97dd1f@nixpkgs.nixlore.dev>
References: <476638@nixpkgs.nixlore.dev> <476638.patch.5613ef97dd1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476638#discussion_r2659159108
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libsystre/package.nix b/pkgs/by-name/li/libsystre/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  buildInputs = [
> +    tre
> +  ];
> +
> +  # libsystre's installed regex.h includes <tre/tre.h>, so consumers need tre headers.
> +  propagatedBuildInputs = [
> +    tre.dev

We shouldn't need to specify a specific output here. buildInputs will usually pull in `.out`, unless `.lib` and/or `.dev` are available.
