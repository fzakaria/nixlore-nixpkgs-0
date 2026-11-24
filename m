From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libadlmidi: init at 1.6.2.1
Date: Tue, 24 Nov 2026 09:14:01 +0000
Message-ID: <592272.rc4677778412@nixpkgs.nixlore.dev>
In-Reply-To: <592272.patch.ce34f25ce756@nixpkgs.nixlore.dev>
References: <592272@nixpkgs.nixlore.dev> <592272.patch.ce34f25ce756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592272#discussion_r4677778412
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libadlmidi/package.nix b/pkgs/by-name/li/libadlmidi/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +    moveToOutput lib/vlc-codec "$vlc"
> +  '';
> +
> +  doInstallCheck = withTools;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  passthru = {
> +    tests.pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };

Version of the pkg-config module can also be checked:


```suggestion
    tests.pkg-config = testers.hasPkgConfigModules {
      package = finalAttrs.finalPackage;
      versionCheck = true;
    };
```
