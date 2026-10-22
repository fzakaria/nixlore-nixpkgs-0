From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] quartus-prime-{standard,pro}: init
Date: Thu, 22 Oct 2026 09:34:18 +0000
Message-ID: <575988.rc4346735610@nixpkgs.nixlore.dev>
In-Reply-To: <575988.rc4341432607@nixpkgs.nixlore.dev>
References: <575988@nixpkgs.nixlore.dev> <575988.rc4341432607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575988#discussion_r4346735610
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quartus-prime-lite/quartus.nix b/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
> @@ -0,0 +1,263 @@
> [...]
> +          curlOptsList = [
> +            "--user-agent"
> +            "Alterabot/1.0"
> +          ];
> +        };
> +    };
> +
> +  meta = {

> What will pop up if I search `quartus` in the official [search](https://search.nixos.org)?

That's easy to answer: `gh pr checkout 575988 && nix search . quartus 2> /dev/null` gives:

```
* legacyPackages.x86_64-linux.quartus-prime (25.1std.0.1129)
  FPGA design and simulation software

* legacyPackages.x86_64-linux.quartus-prime-lite (25.1std.0.1129)
  FPGA design and simulation software

* legacyPackages.x86_64-linux.quartus-prime-pro (26.1.1.130)
  FPGA design and simulation software

* legacyPackages.x86_64-linux.quartus-prime-standard (25.1std.0.1129)
  FPGA design and simulation software
```

Maybe it'd be nice to override the `meta` of each of them so that it'd be slightly easier to figure out the differences. To avoid `quartus-prime` appearing there, we could try to use `variant ? null` and set `meta.broken = variant == null`.
