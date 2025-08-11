From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sasl-xoauth2: init at 0.27
Date: Mon, 11 Aug 2025 14:48:39 +0000
Message-ID: <432579.rc2267020863@nixpkgs.nixlore.dev>
In-Reply-To: <432579.patch.4bf1d7340cda@nixpkgs.nixlore.dev>
References: <432579@nixpkgs.nixlore.dev> <432579.patch.4bf1d7340cda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432579#discussion_r2267020863
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sasl-xoauth2/package.nix b/pkgs/by-name/sa/sasl-xoauth2/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  fixupPhase = ''
> +    runHook preFixup
> +
> +    patchShebangs $out/bin
> +
> +    runHook postFixup
> +  '';

```suggestion
  postPatch = ''
    # Let sasl-xoauth2 find configuration files in /etc
    substituteInPlace src/CMakeLists.txt scripts/sasl-xoauth2-tool.in \
      --replace-fail "\''${CMAKE_INSTALL_FULL_SYSCONFDIR}" '/etc'

    substituteInPlace scripts/sasl-xoauth2-tool.in \
      --replace-fail '#!/usr/bin/python3' '#!${lib.getExe python3}'
  '';

  strictDeps = true;

  nativeBuildInputs = [
    cmake
    pandoc
    pkg-config
    makeWrapper
  ];

  buildInputs = [
    curl
    cyrus_sasl
    jsoncpp
  ];

  postInstall = ''
    wrapProgram $out/bin/${finalAttrs.meta.mainProgram} \
      --prefix PATH : "${pythonEnv}/bin" \
      --set PYTHONPATH "$out/share/:${pythonEnv}/${python3.sitePackages}"
  '';
```
