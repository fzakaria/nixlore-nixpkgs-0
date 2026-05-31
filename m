From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Sun, 31 May 2026 21:00:45 +0000
Message-ID: <490985.rc3330925541@nixpkgs.nixlore.dev>
In-Reply-To: <490985.patch.716e8be9571e@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev> <490985.patch.716e8be9571e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#discussion_r3330925541
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -1,168 +1,551 @@
> [...]
> +    boot.kernel.sysctl = {
> +      "net.core.rmem_max" = 2500000;
> +      "net.core.wmem_max" = 2500000;
> +    };
> +
> +    # If a routing file or directory has been set, add it as a provider in the install configuration
> +    services.traefik = mkIf (isDefault "install.file") {
> +      routing.files = mkIf (!(isDefault "routing.settings")) {

I think this should be the other way around. The `files` implementation adds extra complexity, and there's no need for the `routing.settings` implementation to rely on it as well. 

- Serialize `routing.settings` to `json` with e.g. `pkgs.writeText`, then either:
  - set `install.providers.filename` to that path
  - Symlink that path to `/etc/traefik.yml` or similar, and set `install.providers.filename` to `/etc/traefik.yml`.

And again, this shouldn't be declared here if possible. Declare it in the default for `install.providers.filename` so it's visible to the end user. Refer to 2c for reasoning.
