From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reticulated: init at 1.0.2
Date: Thu, 25 Jun 2026 19:49:32 +0000
Message-ID: <532198.rc3477224789@nixpkgs.nixlore.dev>
In-Reply-To: <532198.patch.920a8c146a1d@nixpkgs.nixlore.dev>
References: <532198@nixpkgs.nixlore.dev> <532198.patch.920a8c146a1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532198#discussion_r3477224789
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reticulated/package.nix b/pkgs/by-name/re/reticulated/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/reticulated \
> +      --set PYTHONPATH $PYTHONPATH \
> +      --set SIM_DATA_DIR "/tmp"
> +  '';
> +
> +  pythonImportsCheck = [ "sim" ];

```suggestion
  pythonImportsCheck = [ "sim" ];
  
  nativeCheckInputs = [
    python3Packages.pytestCheckHook
    versionCheckHook
  ];
```
If that works.
