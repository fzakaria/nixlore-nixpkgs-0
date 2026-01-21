From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: expose factory reset functionality and add repart test case
Date: Wed, 21 Jan 2026 15:43:08 +0000
Message-ID: <481696.rc2713161357@nixpkgs.nixlore.dev>
In-Reply-To: <481696.patch.fc1a08753174@nixpkgs.nixlore.dev>
References: <481696@nixpkgs.nixlore.dev> <481696.patch.fc1a08753174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481696#discussion_r2713161357
X-GitHub-Login: nikstur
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

Why is this necessary? Can you add a comment?
