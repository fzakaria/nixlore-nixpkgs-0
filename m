From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] vscode-extensions.ocamlpro.superbol: init at 1.0.0
Date: Fri, 21 Aug 2026 09:44:04 +0000
Message-ID: <553241.rc3829195571@nixpkgs.nixlore.dev>
In-Reply-To: <553241.patch.f0d23b4df3b6@nixpkgs.nixlore.dev>
References: <553241@nixpkgs.nixlore.dev> <553241.patch.f0d23b4df3b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553241#discussion_r3829195571
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/superbol-studio-oss/default.nix b/pkgs/development/ocaml-modules/superbol-studio-oss/default.nix
> @@ -0,0 +1,196 @@
> [...]
> +      sed -i '/AT_SETUP(\[OPEN OUTPUT COMMIT \/ ROLLBACK\])/a \
> +               AT_SKIP_IF(\[true\])' tests/testsuite.src/run_file.at
> +    '';
> +    installFlags = [ "localedir=$out/share/locale" ];
> +
> +    # Requires a full autoreconf run, but this doesn't work on macos
> +    # Somehow causes segmentation faults when running the tests
> +    meta.broken = stdenv.hostPlatform.isDarwin;

```suggestion
    meta = old.meta // {
      broken = stdenv.hostPlatform.isDarwin;
    };
```
