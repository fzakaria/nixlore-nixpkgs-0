From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Sun, 16 Aug 2026 19:56:05 +0000
Message-ID: <490985.rc3792689262@nixpkgs.nixlore.dev>
In-Reply-To: <490985.patch.2d8d931c0919@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev> <490985.patch.2d8d931c0919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#discussion_r3792689262
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fosrl-badger/package.nix b/pkgs/by-name/fo/fosrl-badger/package.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +  meta = {
> +    description = "Traefik plugin that handles authentication for Pangolin resources";
> +    homepage = "https://plugins.traefik.io/plugins/676da7c6eaa878daeef9c7e9/fossorial-badger";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [
> +      jackr
> +    ];

```suggestion
    maintainers = [
      lib.maintainers.jackr
    ];
```
Minor gripe, I can't say that it actually makes a difference performance wise (I've never been able to get a clear answer) but the general sentiment is to avoid `with` unless necessary.
