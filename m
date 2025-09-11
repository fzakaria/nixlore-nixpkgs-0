From: "scottstephens" <scottstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/tpm2, tpm2-tss, tpm2-pytss: improve usability of TPM2 FAPI
Date: Thu, 11 Sep 2025 20:05:56 +0000
Message-ID: <440251.rc2342214220@nixpkgs.nixlore.dev>
In-Reply-To: <440251.rc2341975318@nixpkgs.nixlore.dev>
References: <440251@nixpkgs.nixlore.dev> <440251.rc2341975318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440251#discussion_r2342214220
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

I'm not seeing a double add. This is what I used to test:
```
nix eval --impure --raw --expr '
    let 
      pkgs = import <nixpkgs> {};
      testingPython = import ./nixos/lib/testing-python.nix { 
        inherit (pkgs) system pkgs; 
      };
      test = testingPython.evalTest (import ./nixos/tests/tpm2.nix);
    in test.config.nodes.machine.services.udev.extraRules
  '
```
and the output:
```
SUBSYSTEM=="virtio-ports", ATTR{name}=="org.qemu.guest_agent.0", TAG+="systemd", ENV{SYSTEMD_WANTS}="qemu-guest-agent.service"

KERNEL=="tun", TAG+="systemd"

# Needed for gpm.
SUBSYSTEM=="input", KERNEL=="mice", TAG+="systemd"

KERNEL=="tpm[0-9]*", TAG+="systemd", MODE="0660", OWNER="tss"
KERNEL=="tpmrm[0-9]*", TAG+="systemd", MODE="0660", OWNER="tss", GROUP="tss"

SUBSYSTEM=="misc", KERNEL=="sgx_enclave",   SYMLINK+="sgx/enclave"
SUBSYSTEM=="misc", KERNEL=="sgx_provision", SYMLINK+="sgx/provision"
```
