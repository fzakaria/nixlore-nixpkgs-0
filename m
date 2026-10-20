From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkdns: init at 0.7.1
Date: Tue, 20 Oct 2026 09:23:36 +0000
Message-ID: <471386.rc4323438002@nixpkgs.nixlore.dev>
In-Reply-To: <471386.patch.dcbf6a3bcf98@nixpkgs.nixlore.dev>
References: <471386@nixpkgs.nixlore.dev> <471386.patch.dcbf6a3bcf98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471386#discussion_r4323438002
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkdns/package.nix b/pkgs/by-name/pk/pkdns/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  rustPlatform,
> +  nix-update-script,
> +  versionCheckHook,
> +}:
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "pkdns";
> +  version = "0.7.1";
> +

consider to enable strictDeps and __structuredAttrs, this does not change the output hash but adopts the current PR requirement

```suggestion

  strictDeps = true;
  __structuredAttrs = true;
```
