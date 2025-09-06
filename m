From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whph: init at 0.16.5
Date: Sat, 06 Sep 2025 18:20:08 +0000
Message-ID: <440683.rc2328130814@nixpkgs.nixlore.dev>
In-Reply-To: <440683.patch.d48f7bfa20f6@nixpkgs.nixlore.dev>
References: <440683@nixpkgs.nixlore.dev> <440683.patch.d48f7bfa20f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440683#discussion_r2328130814
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whph/package.nix b/pkgs/by-name/wh/whph/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  env.NIX_CFLAGS_COMPILE = "-Wno-unused-result";
> +
> +  meta = {
> +    description = "Comprehensive productivity app designed to help you manage tasks, develop new habits, and optimize your time";
> +    homepage = "https://whph.ahmetcetinkaya.me/";
> +    license = lib.licenses.gpl3Only;
> +    mainProgram = "whph";
> +    platforms = [ "x86_64-linux" ];

it seems to build on aarch64-linux: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/17517860561/job/49757749420
```suggestion
    platforms = lib.platforms.linux;
```
