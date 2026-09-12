From: "zinzilulo" <zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mojo-bin: init at 1.0.0
Date: Sat, 12 Sep 2026 14:29:00 +0000
Message-ID: <559250.rc3996501804@nixpkgs.nixlore.dev>
In-Reply-To: <559250.patch.4901f45984cc@nixpkgs.nixlore.dev>
References: <559250@nixpkgs.nixlore.dev> <559250.patch.4901f45984cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559250#discussion_r3996501804
X-GitHub-Login: zinzilulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mojo-bin/package.nix b/pkgs/by-name/mo/mojo-bin/package.nix
> @@ -0,0 +1,204 @@
> [...]
> +    # Unlike the other console scripts, lldb-dap supplies plugin and visualizer
> +    # setup. The wheel expects these two defaults in its process environment.
> +    cat > $out/bin/lldb-dap <<EOF
> +    #!${python3.interpreter}
> +    import os
> +    import sys
> +    sys.path[:0] = ["$sitePackages"] + "${python3.pkgs.makePythonPath pythonDependencies}".split(":")
> +    os.environ.setdefault("MODULAR_MOJO_MAX_LLDB_PLUGIN_PATH", "$sitePackages/modular/lib/libMojoLLDB.so")

On Darwin, dynamic libraries have the extension of `dylib`.

```suggestion
    os.environ.setdefault("MODULAR_MOJO_MAX_LLDB_PLUGIN_PATH", "$sitePackages/modular/lib/libMojoLLDB.${
      if stdenv.hostPlatform.isDarwin then "dylib" else "so"
    }")
```
