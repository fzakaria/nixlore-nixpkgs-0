From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] command-not-found: init package
Date: Fri, 16 Oct 2026 22:09:39 +0000
Message-ID: <574536.rc4299808106@nixpkgs.nixlore.dev>
In-Reply-To: <574536.patch.0d86b7ea3a31@nixpkgs.nixlore.dev>
References: <574536@nixpkgs.nixlore.dev> <574536.patch.0d86b7ea3a31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574536#discussion_r4299808106
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/command-not-found/package.nix b/pkgs/by-name/co/command-not-found/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +      isExecutable = true;
> +      replacements = {
> +        dbPath = dbPath';
> +        perl = perl.withPackages (p: [
> +          p.DBDSQLite
> +          p.StringShellQuote
> +        ]);
> +      };


```suggestion
      replacements = {
        dbPath = dbPath';
        perl = perl.withPackages (p: [
          p.DBDSQLite
          p.StringShellQuote
        ]);
      };
      
      passthru = {
        inherit dbPath;
      };
```

A `passthru.dbPath` may be a nice touch, would allow a simple `nix eval -f . command-not-found.dbPath` to get the `dbPath` set for the package.
