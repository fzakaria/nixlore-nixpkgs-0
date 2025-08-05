From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dte: init at 1.11.1
Date: Tue, 05 Aug 2025 18:23:05 +0000
Message-ID: <431127.rc2255033133@nixpkgs.nixlore.dev>
In-Reply-To: <431127.patch.ade672d6c77d@nixpkgs.nixlore.dev>
References: <431127@nixpkgs.nixlore.dev> <431127.patch.ade672d6c77d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431127#discussion_r2255033133
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dt/dte/package.nix b/pkgs/by-name/dt/dte/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "dte";
> +  version = "1.11.1";
> +
> +  src = fetchFromGitLab {
> +    owner = "craigbarnes";
> +    repo = "dte";
> +    tag = "v${finalAttrs.version}";

This won't work when someone overrides `version` e.g. like this:
```nix
dte.overrideAttrs (prev: {
  version = prev.version + "-patched";
  patches = (prev.patches or []) ++ [ ./my-patch.patch ];
})
```

Use `rec` and see https://github.com/NixOS/nixpkgs/issues/310373
