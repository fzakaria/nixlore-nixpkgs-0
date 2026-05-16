From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netplan: 0.106.1 -> 1.2.2
Date: Sat, 16 May 2026 23:03:40 +0000
Message-ID: <521006.rc3253701140@nixpkgs.nixlore.dev>
In-Reply-To: <521006.patch.ab20775a1732@nixpkgs.nixlore.dev>
References: <521006@nixpkgs.nixlore.dev> <521006.patch.ab20775a1732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521006#discussion_r3253701140
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netplan/package.nix b/pkgs/by-name/ne/netplan/package.nix
> @@ -9,66 +9,89 @@
> [...]
> +  # Wrap the systemd generator to force its argv0 value, ensuring it detects itself being invoked as such
> +  # As netplan installs a systemd generator to function, it requires `systemd.packages = [ pkgs.netplan ];` to make systemd use it
> +  postFixup = ''
> +    wrapProgram $out/bin/netplan \
> +      --prefix PYTHONPATH : "$out/${pythonenv.sitePackages}:${pythonenv}/${pythonenv.sitePackages}" \
> +      --prefix LD_LIBRARY_PATH : "$out/lib"
> +    mv $out/lib/systemd/system-generators/netplan $out/lib/systemd/system-generators/.netplan-wrapped
> +    makeWrapper $out/lib/systemd/system-generators/.netplan-wrapped $out/lib/systemd/system-generators/netplan \

```suggestion
    wrapProgram $out/lib/systemd/system-generators/netplan \
```
