From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geph, gephgui-wry: support aarch64 and darwin
Date: Tue, 19 May 2026 00:30:23 +0000
Message-ID: <518718.rc3262973345@nixpkgs.nixlore.dev>
In-Reply-To: <518718.patch.4fb22c47351a@nixpkgs.nixlore.dev>
References: <518718@nixpkgs.nixlore.dev> <518718.patch.4fb22c47351a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518718#discussion_r3262973345
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geph/package.nix b/pkgs/by-name/ge/geph/package.nix
> @@ -14,27 +15,29 @@
> [...]
>  let
> -  binPath = lib.makeBinPath [
> -    bash
> -    coreutils
> -    iproute2
> -    iptables
> -  ];
> +  binPath = lib.makeBinPath (

I'd suggest reverting this.  `binPath` is only used postPatch/postFixup which is already marked as linux-inly.
