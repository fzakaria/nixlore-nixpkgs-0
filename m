From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpa_supplicant: patch ext_password_file bug
Date: Sat, 13 Sep 2025 04:43:15 +0000
Message-ID: <441467.c3287550290@nixpkgs.nixlore.dev>
In-Reply-To: <441467@nixpkgs.nixlore.dev>
References: <441467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441467#issuecomment-3287550290
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj 
> Does this fix the problem you had with multiple network blocks?

No. This fixes the problem in my test where I tried to do [this](https://github.com/NixOS/nixpkgs/blob/5d5a03cb2dcc32daa742909dd141be3562c7b5fd/nixos/tests/wpa_supplicant.nix#L110-L113)
```nix
 secretsFile = pkgs.writeText "wpa-secrets" ''
              psk_nixos_test=${naughtyPassphrase}
              psk_nixos_test_2=${naughtyPassphrase'}
            '';
```

Specifying `ext:psk_nixos_test_2` to use that password would in fact load the first one, causing my tests to fail. I have used another name in the commit for that reason.

The patch here fixes that, but doesn't allow duplicated network blocks to be specified.

In `wpa_supplicant.conf`, it is possible to have multiple network blocks of the same SSID. However that is not possible due to us using an attrset of keys SSID to the network configuration, since nix guarantees unicity of the keys we can't have two networks of the same SSID.

That is addressed in #441410, hope this clears things up.

Thank you for the quick review of this patch btw!
