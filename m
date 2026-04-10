From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] requireFile: don't perform Bash expansion
Date: Fri, 10 Apr 2026 19:12:15 +0000
Message-ID: <508672.rc3066268152@nixpkgs.nixlore.dev>
In-Reply-To: <508672.rc3066048026@nixpkgs.nixlore.dev>
References: <508672@nixpkgs.nixlore.dev> <508672.rc3066048026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508672#discussion_r3066268152
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -923,19 +923,14 @@ rec {
>          name_ = if name == null then baseNameOf (toString url) else name;
>        in
>        {
> +        inherit msg;
> +        passAsFile = [ "msg" ];

Ah, I had no idea that was a restriction! I've just pushed an updated version that doesn't use `passAsFile`.
