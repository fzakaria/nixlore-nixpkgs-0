From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-bundle: 0.9.0 -> 0.12.0
Date: Mon, 28 Sep 2026 22:55:41 +0000
Message-ID: <567563.rc4127807104@nixpkgs.nixlore.dev>
In-Reply-To: <567563.patch.ea2e2b146a72@nixpkgs.nixlore.dev>
References: <567563@nixpkgs.nixlore.dev> <567563.patch.ea2e2b146a72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567563#discussion_r4127807104
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-bundle/package.nix b/pkgs/by-name/ca/cargo-bundle/package.nix
> @@ -1,50 +1,48 @@
> [...]
> +
> +  # let the integration tests pick up the prebuilt release binary instead of
> +  # assuming a cargo debug-build layout (target/debug/cargo-bundle)
> +  patches = [ ./tests-env.patch ];
>  
> -  nativeBuildInputs = [
> +  # native-tls links openssl on Linux, found via pkg-config; on darwin it
> +  # uses the Security/system-libs framework instead

Also sounds like a bit too excessive comment.

If you insit on leeping it, then I would reformat it like the following:


```suggestion
  # native-tls links openssl on Linux, found via pkg-config;
  # on darwin it uses the Security/system-libs framework instead
```
