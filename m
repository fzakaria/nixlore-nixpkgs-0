From: "Joelgranados" <Joelgranados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvfn: init at 5.1.0
Date: Fri, 15 Aug 2025 08:10:51 +0000
Message-ID: <433639.rc2278506037@nixpkgs.nixlore.dev>
In-Reply-To: <433639.rc2276504532@nixpkgs.nixlore.dev>
References: <433639@nixpkgs.nixlore.dev> <433639.rc2276504532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433639#discussion_r2278506037
X-GitHub-Login: Joelgranados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libvfn/package.nix b/pkgs/by-name/li/libvfn/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    '';
> +    homepage = "https://github.com/SamsungDS/libvfn";
> +    license = lib.licenses.lgpl21Plus;
> +    maintainers = with lib.maintainers; [ joelgranados ];
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +    ];

Short answer is that we have only tested on these two.

Longer answer is that there is a lot of moving parts to this library concerning linux kernel drivers and how it abstracts to the underlying hardware. There could easily be a platform that might work, but does not because it is not abstracted as we expect. I would prefer to leave the two that we have tested and add as abstractions get better.

I'll put in the comment though

Thx for the feedback.
