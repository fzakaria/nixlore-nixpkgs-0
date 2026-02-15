From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivial-builders: fix evaluation when entries is empty
Date: Sun, 15 Feb 2026 20:04:57 +0000
Message-ID: <490790.rc2809891835@nixpkgs.nixlore.dev>
In-Reply-To: <490790.rc2809852726@nixpkgs.nixlore.dev>
References: <490790@nixpkgs.nixlore.dev> <490790.rc2809852726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490790#discussion_r2809891835
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -687,7 +687,7 @@ rec {
>          # This is the best we can do since the other attrs are either defined here, or curried values that
>          # we cannot extract a position from
>          pos =
> -          if lib.isAttrs entries then
> +          if (lib.isAttrs entries) && (entries != { }) then

Oh right. Yes, I don't mind when it's made completely explicit.
