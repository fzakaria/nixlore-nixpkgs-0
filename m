From: "Tomate0613" <Tomate0613@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: godot-mono: Ships incorrect dotnet-sdk version
Date: Mon, 01 Dec 2025 18:02:08 +0000
Message-ID: <463831.c3598082770@nixpkgs.nixlore.dev>
In-Reply-To: <463831@nixpkgs.nixlore.dev>
References: <463831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463831#issuecomment-3598082770
X-GitHub-Login: Tomate0613
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That will error with `error: function 'anonymous lambda' called with unexpected argument 'dotnet-sdk'`

I even tried 
```nix
        (godot-mono.override {
          dotnetCorePackages = pkgs.dotnetCorePackages // {
            sdk_8_0-source = pkgs.dotnet-sdk_9;
            sdk_9_0-source = pkgs.dotnet-sdk_9;
          };
        })
```
but that failed to build last time I tried
