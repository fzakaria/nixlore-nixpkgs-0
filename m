From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] keychron-udev-rules: init at 23-10-2025
Date: Thu, 23 Oct 2025 05:41:13 +0000
Message-ID: <454769.rc2453975781@nixpkgs.nixlore.dev>
In-Reply-To: <454769.patch.6e34ca27418b@nixpkgs.nixlore.dev>
References: <454769@nixpkgs.nixlore.dev> <454769.patch.6e34ca27418b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454769#discussion_r2453975781
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keychron-udev-rules/package.nix b/pkgs/by-name/ke/keychron-udev-rules/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  dontConfigure = true;
> +  dontUnpack = true;
> +  dontBuild = true;
> +  dontFixup = true;
> +
> +  installPhase = ''
> +    install -Dm644 $src $out/lib/udev/rules.d/60-keychron.rules
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    install -Dm644 $src $out/lib/udev/rules.d/60-keychron.rules
    runHook postInstall
  '';
```

Always add these when you are overriding a phase.
