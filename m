From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: Add extra required features
Date: Sun, 19 Apr 2026 18:31:46 +0000
Message-ID: <511413.rc3107305479@nixpkgs.nixlore.dev>
In-Reply-To: <511413.patch.1ecef5cad6dd@nixpkgs.nixlore.dev>
References: <511413@nixpkgs.nixlore.dev> <511413.patch.1ecef5cad6dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511413#discussion_r3107305479
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/run.nix b/nixos/lib/testing/run.nix
> @@ -28,9 +29,59 @@ let
> [...]
> +        defaultText = lib.literalMD "`true` if containers are present.";
> +        description = "Containers use systemd-nspawn, which requires pid 0 inside of the sandbox. `uid-range` enables that.";
> +      };
> +      kvm = mkOption {
> +        type = types.bool;
> +        default = isLinux;
> +        defaultText = lib.literalMD "`true` if built for Linux.";
> +      };

```suggestion
        description = "Whether Linux KVM virtualization is required when running this test. Can be disabled to allow emulated execution.";
      };
```
