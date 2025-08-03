From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ip2asn: init at 0.1.2
Date: Sun, 03 Aug 2025 17:00:51 +0000
Message-ID: <430592.rc2250051885@nixpkgs.nixlore.dev>
In-Reply-To: <430592.rc2250049172@nixpkgs.nixlore.dev>
References: <430592@nixpkgs.nixlore.dev> <430592.rc2250049172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430592#discussion_r2250051885
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ip/ip2asn/package.nix b/pkgs/by-name/ip/ip2asn/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  cargoHash = "sha256-fYg0aIU8usueMg6cMWUcwMIFCinHdm6H7k9ywZGYfg8=";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  cargoBuildFlags = [
> +    "-p"
> +    "ip2asn-cli"
> +    "--target-dir target"

No, the default is `"target/" + <one of these>`:
```console
nix-repl> stdenv.hostPlatform.rust.rustcTarget
"x86_64-unknown-linux-gnu"

nix-repl> stdenv.hostPlatform.rust.cargoShortTarget
"x86_64-unknown-linux-gnu"
```
But, since it's not used anywhere else in the recipe, it shouldn't matter (unless the tests rely on the target dir being `target` and nothing else)
