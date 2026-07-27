From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rust/import-cargo-lock: performance cleanups
Date: Mon, 27 Jul 2026 18:54:53 +0000
Message-ID: <542030.rc3660052032@nixpkgs.nixlore.dev>
In-Reply-To: <542030.patch.1de59380f947@nixpkgs.nixlore.dev>
References: <542030@nixpkgs.nixlore.dev> <542030.patch.1de59380f947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542030#discussion_r3660052032
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
> @@ -8,7 +8,72 @@
> [...]
> +    if parts == null then
> +      null
> +    else
> +      {
> +        url = elemAt parts 0;
> +        sha = elemAt parts 4;
> +      }
> +      // optionalAttrs (type != null) { inherit type value; };

Dumb micro-optimization to avoid `// optionalAttrs`

```suggestion
      {
        url = elemAt parts 0;
        sha = elemAt parts 4;
        ${if type == null then null else "type"} = type;
        ${if type == null then null else "value"} = value;
      };
```
