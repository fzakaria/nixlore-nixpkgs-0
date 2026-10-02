From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] amule: 3.0.1 -> 3.1.0; amule-api: init
Date: Fri, 02 Oct 2026 20:43:23 +0000
Message-ID: <568736.rc4169671511@nixpkgs.nixlore.dev>
In-Reply-To: <568736.rc4169143046@nixpkgs.nixlore.dev>
References: <568736@nixpkgs.nixlore.dev> <568736.rc4169143046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568736#discussion_r4169671511
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amule-api/package.nix b/pkgs/by-name/am/amule-api/package.nix
> @@ -0,0 +1,13 @@
> [...]
> +
> +amule.override (
> +  {
> +    monolithic = false;
> +    apiServer = true;
> +    mainProgram = "amuleapi";
> +  }
> +  // removeAttrs args [ "amule" ]

This is needed when you override `amule-api` (and it's done also by the other `amule-` package by the way).
For instance consider
```nix
pkgs.amule-api.override {
  textClient = true;
}
```
It calls
```nix
amule.override {
  monolithic = false;
  apiServer = true;
  mainProgram = "amuleapi";
  textClient = true;
}
```
Without that line we wouldn't forward the argument `textClient`. But we need to remove `amule` otherwise we would pass a non existing argument making the evaluation fail.
