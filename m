From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] stalwart-mail: rename to stalwart; nixos/stalwart-mail: move to stalwart
Date: Tue, 20 Jan 2026 22:00:03 +0000
Message-ID: <481815.rc2710223058@nixpkgs.nixlore.dev>
In-Reply-To: <481815.patch.12c3b561df35@nixpkgs.nixlore.dev>
References: <481815@nixpkgs.nixlore.dev> <481815.patch.12c3b561df35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481815#discussion_r2710223058
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart.nix b/nixos/modules/services/mail/stalwart.nix
> @@ -190,12 +195,12 @@ in
>            ReadWritePaths = [
>              cfg.dataDir
>            ];
> -          CacheDirectory = "stalwart-mail";
> -          StateDirectory = "stalwart-mail";
> +          CacheDirectory = "stalwart";
> +          StateDirectory = "stalwart";

Same thing goes for this one, changing the StateDirectory will be non-trivial since you cannot easily ensure that the previous content is moved or even still accessible, since the user has also been renamed to stalwart (so it will have another uid/gid).

My advice would be to use `stateVersion` to guard all changes to the unit in general and also to the `dataDir`.
