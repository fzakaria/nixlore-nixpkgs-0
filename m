From: "fuzy112" <fuzy112@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.luks.cryptoModules: aes_generic not found with Linux 7.0
Date: Sun, 19 Apr 2026 07:51:09 +0000
Message-ID: <511100.c4275455986@nixpkgs.nixlore.dev>
In-Reply-To: <511100@nixpkgs.nixlore.dev>
References: <511100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511100#issuecomment-4275455986
X-GitHub-Login: fuzy112
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix has already been merged. It will be available in nixos-25.11 channel in a few days.

In the meantime, you can workaround this issue by adding the following to your configuration:

```nix

boot.initrd.luks.cryptoModules = [
    "aes"
    # "aes_generic"
    "blowfish"
    "twofish"
    "serpent"
    "cbc"
    "xts"
    "lrw"
    "sha1"
    "sha256"
    "sha512"
    "af_alg"
    "algif_skcipher"
    "cryptd"
    "input_leds" # for capslock LED on most keyboards in case decryption requires password
  ];

```
