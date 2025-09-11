From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/tpm2, tpm2-tss, tpm2-pytss: improve usability of TPM2 FAPI
Date: Thu, 11 Sep 2025 20:38:59 +0000
Message-ID: <440251.rc2342288770@nixpkgs.nixlore.dev>
In-Reply-To: <440251.rc2341975318@nixpkgs.nixlore.dev>
References: <440251@nixpkgs.nixlore.dev> <440251.rc2341975318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440251#discussion_r2342288770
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

The case I am worried about is where `tssUser` is non-`null` and `tssGroup` is `null`.  It looks like another set of parens are needed so that `KERNEL=="tpmrm[0-9]*` isn't omitted but `lib.optionalString (tssUser != null) '', OWNER="${tssUser}"''` produces output.

My test in `nix repl -f.` is this:

```
> lib.optionalString false "a" + lib.optionalString true "b"
"b"
```

In other words, `+` binds to the `""` or `''KERNEL=="tpmrm[0-9]*",` (result of `lib.optionalString (tssUser != null || tssGroup != null) ...`).
