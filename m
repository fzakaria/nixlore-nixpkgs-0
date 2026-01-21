From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: expose factory reset functionality and add repart test case
Date: Wed, 21 Jan 2026 16:24:12 +0000
Message-ID: <481696.rc2713341991@nixpkgs.nixlore.dev>
In-Reply-To: <481696.rc2713161357@nixpkgs.nixlore.dev>
References: <481696@nixpkgs.nixlore.dev> <481696.rc2713161357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481696#discussion_r2713341991
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-repart.nix b/nixos/tests/systemd-repart.nix
> @@ -277,4 +277,104 @@ in
> [...]
> +        boot = {
> +          loader.systemd-boot.enable = true;
> +
> +          initrd = {
> +            systemd = {
> +              enable = true;
> +              services.systemd-repart.before = [
> +                "systemd-cryptsetup@state.service"

I added a comment
