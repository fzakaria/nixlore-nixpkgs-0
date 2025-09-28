From: "lenianiva" <lenianiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] concourse: init at 7.14.2
Date: Sun, 28 Sep 2025 06:44:52 +0000
Message-ID: <440052.rc2384691052@nixpkgs.nixlore.dev>
In-Reply-To: <440052.rc2347539019@nixpkgs.nixlore.dev>
References: <440052@nixpkgs.nixlore.dev> <440052.rc2347539019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440052#discussion_r2384691052
X-GitHub-Login: lenianiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/concourse/executable.nix b/pkgs/by-name/co/concourse/executable.nix
> @@ -0,0 +1,96 @@
> [...]
> +          var child_process = require('child_process');
> +          child_process.spawn('${lib.getExe elmPackages.elm}', process.argv.slice(2), { stdio: 'inherit' })
> +            .on('exit', process.exit);
> +        '';
> +      in
> +      ''
> +        cp ${elmWrapperScript} node_modules/elm/bin/elm
> +      '';

I don't think that works. It patches `elm` at a different phase in the execution.
