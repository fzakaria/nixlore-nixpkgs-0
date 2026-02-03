From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwuzla: move override into package.nix
Date: Tue, 03 Feb 2026 01:43:21 +0000
Message-ID: <485692.rc2756754747@nixpkgs.nixlore.dev>
In-Reply-To: <485692.patch.4c848c75668a@nixpkgs.nixlore.dev>
References: <485692@nixpkgs.nixlore.dev> <485692.patch.4c848c75668a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485692#discussion_r2756754747
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwuzla/package.nix b/pkgs/by-name/bi/bitwuzla/package.nix
> @@ -11,6 +11,7 @@
>    gtest,
>    gmp,
>    cadical,
> +  cadical' ? cadical.override { version = "2.1.3"; },

Nice trick. I usually avoid such `?` defaults on callPackage args, however I think we can be confident a `'` (prime) suffixed name won't get supplied from the auto-args `pkgs`.
