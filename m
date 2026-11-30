From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] junixsocket-common: 2.10.1 -> 2.11.1, add updateScript
Date: Mon, 30 Nov 2026 10:50:55 +0000
Message-ID: <590461.rc4738101571@nixpkgs.nixlore.dev>
In-Reply-To: <590461.patch.33b8347122e2@nixpkgs.nixlore.dev>
References: <590461@nixpkgs.nixlore.dev> <590461.patch.33b8347122e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590461#discussion_r4738101571
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchmavenartifact/default.nix b/pkgs/build-support/fetchmavenartifact/default.nix
> @@ -96,5 +98,7 @@ stdenv.mkDerivation {
>    '';
>    # We also add a `jar` attribute that can be used to easily obtain the path
>    # to the downloaded jar file.
> -  passthru.jar = jar;
> +  passthru = passthru // {
> +    inherit jar;
> +  };

Not blocking: I think these are in the wrong order. It's unlikely, but it should be possible for someone passing a `passthru` argument to include a `jar` attribute that overrides the default.
