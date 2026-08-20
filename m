From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prime-agent: init at 0.9.8
Date: Thu, 20 Aug 2026 20:34:28 +0000
Message-ID: <550774.rc3825141549@nixpkgs.nixlore.dev>
In-Reply-To: <550774.patch.08b7947430ac@nixpkgs.nixlore.dev>
References: <550774@nixpkgs.nixlore.dev> <550774.patch.08b7947430ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550774#discussion_r3825141549
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prime-agent/package.nix b/pkgs/by-name/pr/prime-agent/package.nix
> @@ -0,0 +1,230 @@
> [...]
> +    repo = "prime-agent";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-HLuazhuSyp4dXy5fQbgT0QyfE8seHSQpFiQRZFCaE2E=";
> +    # The upstream lockfile omits registry metadata for workspace dependencies.
> +    postFetch = ''
> +      ${lib.optionalString stdenv.hostPlatform.isDarwin "export REQUESTS_CA_BUNDLE=${cacert}/etc/ssl/certs/ca-bundle.crt"}
> +      ${lib.getExe npm-lockfile-fix} $out/package-lock.json
> +    '';

The `npm-lockfile-fix` has been merged in `master`, this can be rebased and cleaned up

```suggestion
    postFetch = '${lib.getExe npm-lockfile-fix} $out/package-lock.json';
```
