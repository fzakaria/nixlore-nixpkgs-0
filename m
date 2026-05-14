From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] losslesscut: init at 3.68.0
Date: Thu, 14 May 2026 10:06:34 +0000
Message-ID: <519226.rc3240609583@nixpkgs.nixlore.dev>
In-Reply-To: <519226.rc3238283501@nixpkgs.nixlore.dev>
References: <519226@nixpkgs.nixlore.dev> <519226.rc3238283501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519226#discussion_r3240609583
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/losslesscut/package.nix b/pkgs/by-name/lo/losslesscut/package.nix
> @@ -0,0 +1,176 @@
> [...]
> +    done
> +
> +    runHook postInstall
> +  '';
> +
> +  __structuredAttrs = true;
> +
> +  passthru.updateScript = nix-update-script { };

Packages who uses `fetchYarnBerryDeps` does not necessarily have `missing-hashes.json`. There are currently 8 packages with `missing-hashes.json` and uses `nix-update-script` in their `passthru.updateScript`.

```console
$ rg -l fetchYarnBerryDeps | wc -l
50
$ rg -l fetchYarnBerryDeps | xargs rg -l updateScript | wc -l
23
$ rg -l fetchYarnBerryDeps | xargs rg -l updateScript | xargs rg -l nix-update-script | wc -l
12
$ rg -l fetchYarnBerryDeps | xargs -I% find % -exec bash -c 'test -f "$(dirname {})/missing-hashes.json"' \; -print | wc -l
35
$ rg -l fetchYarnBerryDeps | xargs -I% find % -exec bash -c 'test -f "$(dirname {})/missing-hashes.json"' \; -print | xargs rg -l updateScript | wc -l
18
$ rg -l fetchYarnBerryDeps | xargs -I% find % -exec bash -c 'test -f "$(dirname {})/missing-hashes.json"' \; -print | xargs rg -l updateScript | xargs rg -l nix-update-script | wc -l
8
```

Thank you for teaching me how to `rg`! It's a lot faster than `find` and `grep`.
