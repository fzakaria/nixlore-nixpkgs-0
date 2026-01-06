From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.jaxtyping: 0.3.4 -> 0.3.5
Date: Tue, 06 Jan 2026 20:41:04 +0000
Message-ID: <477110.rc2666230419@nixpkgs.nixlore.dev>
In-Reply-To: <477110.patch.3be8a68ad3aa@nixpkgs.nixlore.dev>
References: <477110@nixpkgs.nixlore.dev> <477110.patch.3be8a68ad3aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477110#discussion_r2666230419
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxtyping/default.nix b/pkgs/development/python-modules/jaxtyping/default.nix
> @@ -18,58 +18,58 @@
> [...]
> -      check = self.overridePythonAttrs {
> -        # We disable tests because they complain about the version of typeguard being too new.
> -        doCheck = false;
> -        catchConflicts = false;
> -      };
> +  # Enable tests via passthru to avoid cyclic dependency with equinox.
> +  passthru.tests = {
> +    check = jaxtyping.overridePythonAttrs {

```suggestion
    check = finalAttrs.finalPackage.overridePythonAttrs {
```
