From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ufbt: init at 0.2.6
Date: Mon, 16 Mar 2026 23:01:06 +0000
Message-ID: <498413.rc2943463038@nixpkgs.nixlore.dev>
In-Reply-To: <498413.patch.ef1f8e835df6@nixpkgs.nixlore.dev>
References: <498413@nixpkgs.nixlore.dev> <498413.patch.ef1f8e835df6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498413#discussion_r2943463038
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uf/ufbt/package.nix b/pkgs/by-name/uf/ufbt/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +    ln -s ${gcc-arm-13-2}/bin/arm-none-eabi-gdb $out/bin/arm-none-eabi-gdb-py3
> +  '';
> +
> +  nativeBuildInputs = [
> +    python3Packages.setuptools-git-versioning
> +  ];
> +
> +  propagatedBuildInputs = [ ufbt-python ];

```suggestion
  build-system = with python3Packages; [
    setuptools
    setuptools-git-versioning
  ];

  dependencies = with python3Packages; [
    pyserial
    oslex
    ansi
    protobuf
    pyelftools
    colorlog
  ];
```
