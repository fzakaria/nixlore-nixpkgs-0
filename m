From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchItchIo: init
Date: Tue, 27 Jan 2026 20:34:30 +0000
Message-ID: <470088.rc2733727864@nixpkgs.nixlore.dev>
In-Reply-To: <470088.rc2733486608@nixpkgs.nixlore.dev>
References: <470088@nixpkgs.nixlore.dev> <470088.rc2733486608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470088#discussion_r2733727864
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchitchio/default.nix b/pkgs/build-support/fetchitchio/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +      gameUrl ? null,
> +      extraMessage ? null,
> +      ...
> +    }:
> +    {
> +      url =
> +        if apiKey == "" then
> +          throw "Either set NIXPKGS_ITCHIO_API_KEY or manually download ${

How is that fine? If a user sets `NIXPKGS_ITCHIO_API_KEY` it will do nothing. I would say either remove the api key var or set the attribute
