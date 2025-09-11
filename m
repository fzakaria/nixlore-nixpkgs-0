From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/tpm2, tpm2-tss, tpm2-pytss: improve usability of TPM2 FAPI
Date: Thu, 11 Sep 2025 22:11:41 +0000
Message-ID: <440251.rc2342445906@nixpkgs.nixlore.dev>
In-Reply-To: <440251.rc2341975318@nixpkgs.nixlore.dev>
References: <440251@nixpkgs.nixlore.dev> <440251.rc2341975318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440251#discussion_r2342445906
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/tpm2.nix b/nixos/modules/security/tpm2.nix
> @@ -12,9 +12,13 @@ let
>    # the tssGroup is only allowed to access the kernel resource manager
>    # Therefore, if either of the two are null, the respective part isn't generated
>    udevRules = tssUser: tssGroup: ''
> -    ${lib.optionalString (tssUser != null) ''KERNEL=="tpm[0-9]*", MODE="0660", OWNER="${tssUser}"''}
> +    ${lib.optionalString (
> +      tssUser != null
> +    ) ''KERNEL=="tpm[0-9]*", TAG+="systemd", MODE="0660", OWNER="${tssUser}"''}

Ok, figured out what I was hung up about (sorry, am sick and jetlagged from NixCon)

> `tssUser != null || tssGroup != null`

I had been reading this as `tssUser != null && tssGroup != null` which is obviously incorrect.
