From: "sotormd" <sotormd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] subjack: init at 3.0.0
Date: Fri, 08 May 2026 16:03:54 +0000
Message-ID: <517998.rc3209847117@nixpkgs.nixlore.dev>
In-Reply-To: <517998.patch.db75133b9649@nixpkgs.nixlore.dev>
References: <517998@nixpkgs.nixlore.dev> <517998.patch.db75133b9649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517998#discussion_r3209847117
X-GitHub-Login: sotormd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/subjack/package.nix b/pkgs/by-name/su/subjack/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "DNS Takeover Scanner written in Go";
> +    mainProgram = "subjack";
> +    homepage = "https://github.com/haccer/subjack";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ fxai ]; # Add yourself here!
> +  };

```suggestion
  meta = {
    description = "DNS Takeover Scanner written in Go";
    mainProgram = "subjack";
    homepage = "https://github.com/haccer/subjack";
    license = lib.licenses.asl20;
    platforms = lib.platforms.linux;
    maintainers = with lib.maintainers; [ fxai ];
  };
```
Remember to add a platform! I've mentioned linux here, but you can add whatever its targetting.
Also, remove unnecessary comment and `with lib;`
