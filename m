From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octobot-bin: init at 2.1.1
Date: Wed, 08 Apr 2026 06:06:16 +0000
Message-ID: <507545.rc3049476603@nixpkgs.nixlore.dev>
In-Reply-To: <507545.patch.6388dcb459ba@nixpkgs.nixlore.dev>
References: <507545@nixpkgs.nixlore.dev> <507545.patch.6388dcb459ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507545#discussion_r3049476603
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/octobot-bin/package.nix b/pkgs/by-name/oc/octobot-bin/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    sha256 = archConfig.sha256;
> +  };
> +
> +  dontUnpack = true;
> +
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +  ];

```suggestion
{
  autoPatchelfHook,
  fetchurl,
  lib,
  openssl,
  stdenvNoCC,
  zlib,
}:

stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "octobot-bin";
  version = "2.1.1";

  src = fetchurl (
    let
      platform =
        {
          "aarch64-linux" = {
            arch = "arm64";
            hash = "";
          };
          "x86_64-linux" = {
            arch = "x64";
            hash = "sha256-nDXWD1jzJtsFT+W8EAs3k+17s/15ZtgDbNqA2Pe2Ed4=";
          };
        }
        .${stdenvNoCC.hostPlatform.system};
    in
    {
      url = "https://github.com/Drakkar-Software/octobot/releases/download/${finalAttrs.version}/octobot_linux_${platform.arch}";
      inherit (platform) hash;
    }
  );

  dontUnpack = true;

  strictDeps = true;

  nativeBuildInputs = [ autoPatchelfHook ];
```

You also need to put in the `sha256` for `aarch64-linux`.
