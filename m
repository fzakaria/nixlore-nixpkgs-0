From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] unsloth: fix build on aarch64-darwin
Date: Sat, 09 May 2026 08:44:52 +0000
Message-ID: <513504.rc3212860488@nixpkgs.nixlore.dev>
In-Reply-To: <513504.patch.e3ac0246d07e@nixpkgs.nixlore.dev>
References: <513504@nixpkgs.nixlore.dev> <513504.patch.e3ac0246d07e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513504#discussion_r3212860488
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cut-cross-entropy/default.nix b/pkgs/development/python-modules/cut-cross-entropy/default.nix
> @@ -43,6 +44,8 @@ buildPythonPackage {
>  
>    dependencies = [
>      torch
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [

Could you add a comment explaining why `triton` is needed when building on Linux?
