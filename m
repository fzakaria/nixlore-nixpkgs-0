From: "scottstephens" <scottstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/tpm2, tpm2-tss, tpm2-pytss: improve usability of TPM2 FAPI
Date: Thu, 11 Sep 2025 21:52:57 +0000
Message-ID: <440251.rc2342420440@nixpkgs.nixlore.dev>
In-Reply-To: <440251.rc2341975318@nixpkgs.nixlore.dev>
References: <440251@nixpkgs.nixlore.dev> <440251.rc2341975318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440251#discussion_r2342420440
X-GitHub-Login: scottstephens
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

Sorry, still confused... it seems like you're concerned that `+` has a higher precedence than a function argument, but it seems like your example demonstrates the opposite. Here's your example along with another couple to demonstrate that a function call has higher precedence than the `+` operator:

```
nix-repl> lib.optionalString false "a" + lib.optionalString true "b"
"b"

nix-repl> (lib.optionalString false "a") + (lib.optionalString true "b")
"b"

nix-repl> lib.optionalString false ("a" + (lib.optionalString true "b")) 
""
```

Here's a little snippet to do an end to end test of how the udev rules end up:

```
nix eval --impure --raw --expr '
    let 
      evalConfig = import ./nixos/lib/eval-config.nix;
      system = evalConfig {
        system = "x86_64-linux";
        modules = [
          {
            security.tpm2 = {
              enable = true;
              tssUser = "a-tss-user";
              tssGroup = null;
            };
            services.udev.enable = true;
          }
        ];
      };
    in system.config.services.udev.extraRules
  '
```

the output is 

```
KERNEL=="tun", TAG+="systemd"

# Needed for gpm.
SUBSYSTEM=="input", KERNEL=="mice", TAG+="systemd"

KERNEL=="tpm[0-9]*", TAG+="systemd", MODE="0660", OWNER="a-tss-user"
KERNEL=="tpmrm[0-9]*", TAG+="systemd", MODE="0660", OWNER="a-tss-user"

SUBSYSTEM=="misc", KERNEL=="sgx_enclave",   SYMLINK+="sgx/enclave"
SUBSYSTEM=="misc", KERNEL=="sgx_provision", SYMLINK+="sgx/provision"
```

and doesn't seem problematic to me.
