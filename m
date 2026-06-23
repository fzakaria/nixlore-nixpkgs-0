From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fprintd: Add separate enablePam option to fprintd service
Date: Tue, 23 Jun 2026 16:33:41 +0000
Message-ID: <533026.rc3461346691@nixpkgs.nixlore.dev>
In-Reply-To: <533026.patch.49521b50d7f1@nixpkgs.nixlore.dev>
References: <533026@nixpkgs.nixlore.dev> <533026.patch.49521b50d7f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533026#discussion_r3461346691
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -375,12 +375,17 @@ let
> [...]
>            description = ''
>              If set, fingerprint reader will be used (if exists and
>              your fingerprints are enrolled).
> +
> +            Note: this setting should only be enabled for clients that can ensure
> +            user attention such as lockscreens.
> +            Otherwise your system will become vulnerable to CVE-2024-37408.
> +            See https://github.com/NixOS/nixpkgs/issues/442117

```suggestion
            ::: {.note}
            This setting should only be enabled for clients that can ensure
            user attention, such as lockscreens.
            Otherwise your system will become vulnerable to CVE-2024-37408.
            See https://github.com/NixOS/nixpkgs/issues/442117
            :::
```
Grammar (missing comma) and formatting, but i agree with the sentiment
