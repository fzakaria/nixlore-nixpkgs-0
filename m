From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mailpit: fix build on aarch64-linux
Date: Mon, 02 Feb 2026 06:06:58 +0000
Message-ID: <486143.rc2752702690@nixpkgs.nixlore.dev>
In-Reply-To: <486143.rc2752661798@nixpkgs.nixlore.dev>
References: <486143@nixpkgs.nixlore.dev> <486143.rc2752661798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486143#discussion_r2752702690
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mailpit/package.nix b/pkgs/by-name/ma/mailpit/package.nix
> @@ -61,41 +64,50 @@ let
> [...]
> -    inherit (nixosTests) mailpit;
> -    version = testers.testVersion {
> -      package = mailpit;
> -      command = "mailpit version --no-release-check";
> +  passthru = {
> +    tests = {
> +      inherit (nixosTests) mailpit;
> +      version = testers.testVersion {

can't use it due to the extra `--no-release-check`

using a simple `grep -q` in the installCheckPhase now
