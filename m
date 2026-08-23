From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stats: refactor build to data-driven Nix functions
Date: Sun, 23 Aug 2026 23:12:28 +0000
Message-ID: <542371.rc3839853365@nixpkgs.nixlore.dev>
In-Reply-To: <542371.patch.32f776c9c584@nixpkgs.nixlore.dev>
References: <542371@nixpkgs.nixlore.dev> <542371.patch.32f776c9c584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542371#discussion_r3839853365
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stats/package.nix b/pkgs/by-name/st/stats/package.nix
> @@ -15,20 +15,60 @@
> [...]
> +      name = "Bluetooth";
> +      sysFrameworks = [
> +        "IOKit"
> +        "IOBluetooth"
> +        "CoreBluetooth"
> +      ];
> +    }
> +    { name = "Sensors"; } # custom build (ObjC + Swift)

Can we fold Sensors into the same module table instead of keeping a second build path?

```nix
{
  name = "Sensors";
  bridgingHeader = "Modules/Sensors/bridge.h";
  frameworks = [ "IOKit" ];
  libraries = [ "IOReport" ];
  objcSource = "reader.m";
}
```

Then the shared builder can compile `objcSource` when present.
