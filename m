From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freshrss: 1.30.2 -> 1.31.0
Date: Tue, 24 Nov 2026 22:33:55 +0000
Message-ID: <577082.rc4687457332@nixpkgs.nixlore.dev>
In-Reply-To: <577082.patch.f461b3878b04@nixpkgs.nixlore.dev>
References: <577082@nixpkgs.nixlore.dev> <577082.patch.f461b3878b04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577082#discussion_r4687457332
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/freshrss/updater.nix b/nixos/tests/freshrss/updater.nix
> @@ -66,6 +66,7 @@ in
>      ''
>        machine.wait_for_unit("multi-user.target")
>        machine.wait_for_unit("freshrss-config.service")
> +      machine.succeed("systemctl restart freshrss-config.service")

restarting it takes the update-user path instead of create-user so we might as well make sure that doesn't fail.
