From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: Add extra required features
Date: Sun, 19 Apr 2026 18:33:36 +0000
Message-ID: <511413.rc3107307549@nixpkgs.nixlore.dev>
In-Reply-To: <511413.patch.1ecef5cad6dd@nixpkgs.nixlore.dev>
References: <511413@nixpkgs.nixlore.dev> <511413.patch.1ecef5cad6dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511413#discussion_r3107307549
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/run.nix b/nixos/lib/testing/run.nix
> @@ -28,9 +29,59 @@ let
> [...]
> +        default = isLinux;
> +        defaultText = lib.literalMD "`true` if built for Linux.";
> +      };
> +      apple-virt = mkOption {
> +        type = types.bool;
> +        default = isDarwin;
> +        defaultText = lib.literalMD "`true` if built for Darwin.";
> +      };

```suggestion
        description = "Whether Apple virtualization functionality is required for running this test.";
      };
```

Not sure about operating macOS in a VM without nested virt, so I won't say anything about emulated execution.
