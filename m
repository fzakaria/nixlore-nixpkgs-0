From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] garage: enable on darwin, move to by-name
Date: Sat, 14 Nov 2026 01:04:36 +0000
Message-ID: <585360.rc4570428305@nixpkgs.nixlore.dev>
In-Reply-To: <585360.patch.2f19487e739a@nixpkgs.nixlore.dev>
References: <585360@nixpkgs.nixlore.dev> <585360.patch.2f19487e739a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585360#discussion_r4570428305
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/garage_2/package.nix b/pkgs/by-name/ga/garage_2/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +        installShellCompletion --cmd garage \
> +          --bash <($out/bin/garage completions bash) \
> +          --fish <($out/bin/garage completions fish) \
> +          --zsh <($out/bin/garage completions zsh)
> +      '';
> +
> +  passthru = {
> +    tests = lib.optionalAttrs (!eol) nixosTests."garage_${lib.versions.major version}";

Gate `nixosTests` on `stdenv.hostPlatform.isLinux` so Darwin builds and `nixpkgs-review` do not try to run Linux VM tests:

```suggestion
    tests = lib.optionalAttrs (!eol && stdenv.hostPlatform.isLinux) nixosTests."garage_${lib.versions.major version}";
```
