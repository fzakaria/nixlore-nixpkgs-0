From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] asciinema_3: 3.0.0 -> 3.0.1
Date: Mon, 03 Nov 2025 15:07:10 +0000
Message-ID: <455281.rc2486809018@nixpkgs.nixlore.dev>
In-Reply-To: <455281.patch.783c88af4cf5@nixpkgs.nixlore.dev>
References: <455281@nixpkgs.nixlore.dev> <455281.patch.783c88af4cf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455281#discussion_r2486809018
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asciinema_3/package.nix b/pkgs/by-name/as/asciinema_3/package.nix
> @@ -7,64 +7,61 @@
> [...]
>  
> -    passthru = {
> -      tests.version = testers.testVersion {
> -        package = self;
> -        command = "asciinema --version";
> -      };
> +  passthru = {
> +    tests.version = testers.testVersion {

Can use versionCheckHook here, it will run at build time instead of having to run passthru.tests separately.
