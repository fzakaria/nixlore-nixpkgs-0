From: "mrdev023" <mrdev023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.hid-fanatecff: install module via modules_install
Date: Wed, 21 Oct 2026 13:57:33 +0000
Message-ID: <576845.c6317894905@nixpkgs.nixlore.dev>
In-Reply-To: <576845@nixpkgs.nixlore.dev>
References: <576845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576845#issuecomment-6317894905
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build look like this

(Built with: `nix build .#linuxPackages.hid-fanatecff -o result-fanatec`)

```bash
$ find -L result-fanatec/ -type f
result-fanatec/lib/udev/rules.d/99-fanatec.rules
result-fanatec/lib/modules/6.18.57/kernel/drivers/hid/hid-fanatec.ko.cer
result-fanatec/lib/modules/6.18.57/kernel/drivers/hid/hid-fanatec.ko.xz
```

```bash
$ nix shell nixpkgs#kmod -c modinfo result-fanatec/lib/modules/*/kernel/drivers/hid/hid-fanatec.ko.xz
filename:       /home/florian/Projets/Perso/nixpkgs/result-fanatec/lib/modules/6.18.57/kernel/drivers/hid/hid-fanatec.ko.xz
description:    A driver for the Fanatec CSL Elite
author:         gotzl
license:        GPL
alias:          hid:b0003g*v00000EB7p00000197
alias:          hid:b0003g*v00000EB7p00000011
alias:          hid:b0003g*v00000EB7p00000020
alias:          hid:b0003g*v00000EB7p00000007
alias:          hid:b0003g*v00000EB7p00000006
alias:          hid:b0003g*v00000EB7p00006206
alias:          hid:b0003g*v00000EB7p00006205
alias:          hid:b0003g*v00000EB7p00006204
alias:          hid:b0003g*v00000EB7p00000005
alias:          hid:b0003g*v00000EB7p00000E03
alias:          hid:b0003g*v00000EB7p0000183B
alias:          hid:b0003g*v00000EB7p00000004
alias:          hid:b0003g*v00000EB7p00000001
depends:        hid,led-class
name:           hid_fanatec
retpoline:      Y
vermagic:       6.18.57 SMP preempt mod_unload
sig_id:         PKCS#7
signer:
sig_key:
sig_hashalgo:   unknown
signature:
parm:           init_range:int
parm:           enable_module_init_led:int
parm:           debug_raw_event:ulong
parm:           profile:Enable profile debug messages. (int)
parm:           init_load:int
parm:           hidraw_pid:bool
parm:           custom_button_mapping:bool
```

```bash
$ nix shell nixpkgs#openssl -c openssl x509 -inform DER -noout -text \
    -in result-fanatec/lib/modules/*/kernel/drivers/hid/hid-fanatec.ko.cer
Certificate:
    Data:
        Version: 1 (0x0)
        Serial Number:
            7f:0a:fa:b3:26:08:e9:7d:22:29:a6:80:56:0f:c2:7f:3b
        Signature Algorithm: ecdsa-with-SHA1
        Issuer: CN=ko
        Validity
            Not Before: Jan  1 00:00:00 1970 GMT
            Not After : Dec 31 23:59:59 2049 GMT
        Subject: CN=hid-fanatec.ko
        Subject Public Key Info:
            Public Key Algorithm: id-ecPublicKey
                Public-Key: (256 bit)
                pub:
                    04:29:59:16:7b:6e:00:2d:36:de:c6:47:e9:e4:35:
                    bb:5d:a4:96:24:39:39:9b:cc:e1:2c:4b:c7:1a:9a:
                    be:ed:a0:92:b4:bf:cb:30:61:f4:e9:7b:49:d3:9a:
                    dc:60:10:7e:b4:39:d2:48:09:ee:f6:2d:fa:9f:83:
                    93:f9:de:7c:51
                ASN1 OID: prime256v1
                NIST CURVE: P-256
    Signature Algorithm: ecdsa-with-SHA1
    Signature Value:
        00:00:00:00:00:00:00:00:00:00:00:00:00:00:00:00:00:00:
        00:00:00:00:00:00:00:00:00:00:00:00:00:00:00:00:00:00:
        00:00:00:00:00:00:00:00
```
