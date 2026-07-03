From: "MacaylaMarvelous81" <MacaylaMarvelous81@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fire-alpaca: init at 2.16.3
Date: Fri, 03 Jul 2026 05:09:52 +0000
Message-ID: <533820.rc3517589581@nixpkgs.nixlore.dev>
In-Reply-To: <533820.patch.887786d0406e@nixpkgs.nixlore.dev>
References: <533820@nixpkgs.nixlore.dev> <533820.patch.887786d0406e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533820#discussion_r3517589581
X-GitHub-Login: MacaylaMarvelous81
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fire-alpaca/package.nix b/pkgs/by-name/fi/fire-alpaca/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +    platforms = [
> +      "aarch64-darwin"
> +      "x86_64-linux"
> +    ];
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +  };
> +in
> +if stdenvNoCC.hostPlatform.system == "aarch64-darwin" then

```suggestion
if stdenvNoCC.hostPlatform.isDarwin then
```

`isDarwin` seems fit for this check because this is applicable to Darwin platforms.
