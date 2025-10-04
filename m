From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dingtalk: init linux at 8.1.0.6021101 and darwin at 8.2.10
Date: Sat, 04 Oct 2025 09:18:46 +0000
Message-ID: <431371.rc2403871343@nixpkgs.nixlore.dev>
In-Reply-To: <431371.patch.1d7eb31f9c3f@nixpkgs.nixlore.dev>
References: <431371@nixpkgs.nixlore.dev> <431371.patch.1d7eb31f9c3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431371#discussion_r2403871343
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dingtalk/darwin.nix b/pkgs/by-name/di/dingtalk/darwin.nix
> @@ -0,0 +1,67 @@
> [...]
> +      if [ -n "$app_bundle" ]; then
> +        mkdir -p $out/Applications
> +        cp -a "$app_bundle" $out/Applications/
> +      fi
> +    fi
> +
> +    runHook postInstall
> +  '';

```suggestion
  nativeBuildInputs = [
    cpio
    pbzx
    undmg
    xarMinimal
  ];

  postUnpack = ''
    xar -x -f DingTalkInstaller.pkg
    pbzx -n ./DingTalk.pkg/Payload | cpio -i
  '';

  sourceRoot = ".";

  installPhase = ''
    runHook preInstall

    mkdir -p $out/Applications
    cp -r ./Applications/DingTalk.app $out/Applications/

    runHook postInstall
  '';
```
