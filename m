From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] concourse: init at 7.14.2
Date: Thu, 25 Dec 2025 12:26:32 +0000
Message-ID: <440052.rc2646950356@nixpkgs.nixlore.dev>
In-Reply-To: <440052.patch.1b215da7507f@nixpkgs.nixlore.dev>
References: <440052@nixpkgs.nixlore.dev> <440052.patch.1b215da7507f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440052#discussion_r2646950356
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/concourse/update-script.nix b/pkgs/by-name/co/concourse/update-script.nix
> @@ -0,0 +1,51 @@
> [...]
> +  nix-update,
> +  elm2nix,
> +  nixfmt,
> +  writeShellScript,
> +  jq,
> +}:
> +
> +writeShellScript "update-concourse" ''

This is a update script, it should check for new versions instead of using the current one.  As a result, there's no need to write this as a Nix file. Instead you can use a shell script directly like this: https://github.com/NixOS/nixpkgs/blob/112ade5792bef33bc669fbd2fc738b31cae84dd3/pkgs/by-name/qq/qq/update.sh.
