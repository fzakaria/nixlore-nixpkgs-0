From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphify: fix child interpreter dependency discovery
Date: Tue, 08 Dec 2026 22:27:00 +0000
Message-ID: <576766.rc4848665944@nixpkgs.nixlore.dev>
In-Reply-To: <576766.patch.e088820fd246@nixpkgs.nixlore.dev>
References: <576766@nixpkgs.nixlore.dev> <576766.patch.e088820fd246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576766#discussion_r4848665944
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphify/package.nix b/pkgs/by-name/gr/graphify/package.nix
> @@ -119,6 +119,15 @@ python3Packages.buildPythonApplication rec {
> [...]
>  
> +  # `graphify update` re-execs the interpreter. The child interpreter needs the graphify package
> +  # and its dependencies.
> +  makeWrapperArgs = [
> +    "--prefix"
> +    "PYTHONPATH"
> +    ":"
> +    "${placeholder "out"}/${python3.sitePackages}:${python3Packages.makePythonPath dependencies}"

please rebase and use:

```suggestion
    "${placeholder "out"}/${python3.sitePackages}:${python3Packages.makePythonPath finalAttrs.dependencies}"
```

sadly can not test it like this.
