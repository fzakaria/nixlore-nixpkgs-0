From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] quartus-prime-{standard,pro}: init
Date: Mon, 19 Oct 2026 15:05:40 +0000
Message-ID: <575988.rc4315424651@nixpkgs.nixlore.dev>
In-Reply-To: <575988.patch.e26b6bc92c89@nixpkgs.nixlore.dev>
References: <575988@nixpkgs.nixlore.dev> <575988.patch.e26b6bc92c89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575988#discussion_r4315424651
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quartus-prime-lite/package.nix b/pkgs/by-name/qu/quartus-prime-lite/package.nix
> @@ -135,7 +135,7 @@ buildFHSEnv (finalAttrs: {
>        "${unwrapped}"/questa_fse/linux_x86_64/lmutil
>      )
>  
> -    wrapper=$out/bin/quartus-prime-lite
> +    wrapper=$out/bin/${finalAttrs.pname}

I'd use `quartus-prime-${finalAttrs.passthru.unwrapped.variant}` here too. See https://github.com/NixOS/nixpkgs/issues/310373 .
