From: "t0yv0" <t0yv0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: disable ntl threading on darwin
Date: Tue, 14 Jul 2026 01:54:51 +0000
Message-ID: <541155.rc3575516472@nixpkgs.nixlore.dev>
In-Reply-To: <541155.rc3568193007@nixpkgs.nixlore.dev>
References: <541155@nixpkgs.nixlore.dev> <541155.rc3568193007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541155#discussion_r3575516472
X-GitHub-Login: t0yv0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sage/sagelib.nix b/pkgs/by-name/sa/sage/sagelib.nix
> @@ -19,6 +19,7 @@
>    brial,
>    cliquer,
>    eclib,
> +  eclibEnabled ? !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64),

This is a good call-out. I have started the work from nixpkgs-26.05-darwin where this was broken but looks like it has since been fixed on master. Re-testing without these changes still works, so let me drop them.
