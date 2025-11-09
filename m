From: "l1npengfih" <l1npengfih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlequalizer: init at 1.0.0
Date: Sun, 09 Nov 2025 22:34:46 +0000
Message-ID: <459902.c3508899674@nixpkgs.nixlore.dev>
In-Reply-To: <459902@nixpkgs.nixlore.dev>
References: <459902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459902#issuecomment-3508899674
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @l1npengtul The standalone doesn't open the gui on my machine either, but I was hoping that was a fluke on my machine.
> It does create jack ports however.
> @zsliu98 Do you have any idea why the GUI of the standalone doesn't open, based on the build logs or the pkg inputs?
> 
> Maybe I should restrict the builds to just the VST3 and the LV2.
> @l1npengtul Do those work for you? 

oops forgot you needed the nix ldflags incantation 

```
  NIX_LDFLAGS = (
    toString [
      "-lX11"
      "-lXext"
      "-lXcomposite"
      "-lXcursor"
      "-lXinerama"
      "-lXrandr"
      "-lXtst"
      "-lXdmcp"
    ]
  );
```
