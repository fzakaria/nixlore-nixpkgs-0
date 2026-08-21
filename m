From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: 20.2.3 -> 20.2.4
Date: Fri, 21 Aug 2026 04:25:10 +0000
Message-ID: <554686.c5365181492@nixpkgs.nixlore.dev>
In-Reply-To: <554686@nixpkgs.nixlore.dev>
References: <554686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554686#issuecomment-5365181492
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shorten OK, but I think we should keep the links and the error message to grep for, I always find that useful in that flood of VM test output.

Yes I meant the message as temporary until thoroughly reviewed.
If you're happy with it, please feel free to amend it into the upgrade commit so tests are green.

I'm already away from PC right now so can do earliest tomorrow.

Aug 21, 2026 06:21:18 Katze ***@***.***>:

> 
> ***@***.**** commented on this pull request.
> 
> I haven't run the tests yet, and the commit message was probably meant to be temporary, but if the tests pass this way I feel like we can merge this. It is reasonably urgent after all.
> 
> ----------------------------------------
> 
> In nixos/tests/ceph-multi-node-bluestore.nix[https://github.com/NixOS/nixpkgs/pull/554686#discussion_r3827197071]:
> 
>> +    # The in-kernel CephFS client cannot use the `aes256k` cipher that Ceph
> +    # creates keys with by default: `libceph` rejects the resulting 32-byte
> +    # secret with "libceph: secret too big 32" and the mount fails with
> +    # "adding ceph secret key to kernel failed: Invalid argument".
> +    # Upstream's fix is to have up-to-date client software (see
> +    # https://docs.ceph.com/en/tentacle/rados/configuration/auth-config-ref/#cephx-upgrade),
> +    # but `ceph.ko`/`libceph.ko` ship with the kernel rather than with Ceph, so
> +    # that is not something a Ceph version bump can provide.
> +    # Until the kernel supports 32-byte secrets, give *only* this client a key
> +    # with the legacy `aes` cipher (permitted via `--auth-allowed-ciphers`
> +    # above). Once `libceph` copes with `aes256k`, drop `--key-type=aes`, the
> +    # extra cipher in the monmap and the health mute below, and let the kernel
> +    # client use `client.admin` like the FUSE client does.
> 
> I think you can shorten this entire comment down to "aes256k requires Linux kernel 7.0 or higher".
> 
> ----------------------------------------
> 
> In nixos/tests/ceph-multi-node-bluestore.nix[https://github.com/NixOS/nixpkgs/pull/554686#discussion_r3827213860]:
> 
>> @@ -297,16 +294,44 @@ let
>          "sudo -u ceph ceph-authtool --create-keyring /tmp/ceph.mon.keyring --gen-key -n mon. --cap mon 'allow *'",
>          "sudo -u ceph ceph-authtool --create-keyring /etc/ceph/ceph.client.admin.keyring --gen-key -n client.admin --cap mon 'allow *' --cap osd 'allow *' --cap mds 'allow *' --cap mgr 'allow *'",
>          "sudo -u ceph ceph-authtool /tmp/ceph.mon.keyring --import-keyring /etc/ceph/ceph.client.admin.keyring",
> -        "monmaptool --create --add ${cfg.monA.name} ${cfg.monA.ip} --fsid ${cfg.clusterId} /tmp/monmap",
> +        # Create the monmap with both a msgr2 (v2) and a legacy (v1) address.
> 
> Personally I don't think there's much benefit to actually testing the old v1 protocol. v2 has been around for quite a few major releases now. Personally I rely on the transport encryption (*ms_{cluster,client}_mode=secure*) heavily, and I don't think v1 even has that, so I haven't touched it in.… ever actually.
> 
> ----------------------------------------
> 
> In nixos/tests/ceph-multi-node-bluestore.nix[https://github.com/NixOS/nixpkgs/pull/554686#discussion_r3827222130]:
> 
>> @@ -297,16 +294,44 @@ let
>          "sudo -u ceph ceph-authtool --create-keyring /tmp/ceph.mon.keyring --gen-key -n mon. --cap mon 'allow *'",
>          "sudo -u ceph ceph-authtool --create-keyring /etc/ceph/ceph.client.admin.keyring --gen-key -n client.admin --cap mon 'allow *' --cap osd 'allow *' --cap mds 'allow *' --cap mgr 'allow *'",
>          "sudo -u ceph ceph-authtool /tmp/ceph.mon.keyring --import-keyring /etc/ceph/ceph.client.admin.keyring",
> -        "monmaptool --create --add ${cfg.monA.name} ${cfg.monA.ip} --fsid ${cfg.clusterId} /tmp/monmap",
> +        # Create the monmap with both a msgr2 (v2) and a legacy (v1) address.
> +        # Using plain `--add` yields a v1-only monmap, which leaves the cluster
> +        # in HEALTH_WARN with MON_MSGR2_NOT_ENABLED. Running `ceph mon
> +        # enable-msgr2` afterwards is not enough: it rewrites the monmap (a
> +        # subsequent `ceph mon dump` does show the v2 address), but the health
> +        # check keeps reporting the mon as v1-only indefinitely.
> +        #
> +        # For the CephFS variant, `--auth-allowed-ciphers` additionally permits
> +        # the legacy `aes` cipher next to the default `aes256k`, which is
> +        # required by the in-kernel CephFS client; see the `client.kclient`
> +        # credential. Daemons still use `aes256k`: only that one client key is
> +        # `aes`, and only in that variant.
> +        # TODO: Switch this to the safer `aes256k` once our kernel supports that.
> +        "monmaptool --create --addv ${cfg.monA.name} '[v2:${cfg.monA.ip}:3300,v1:${cfg.monA.ip}:6789]'${lib.optionalString withCephfs " --auth-allowed-ciphers=aes,aes256k"} --fsid ${cfg.clusterId} /tmp/monmap",
> 
> We might want to set *auth_preferred_cipher*. Not sure which value, but we should at least make sure that we know which value is used in the tests (i.e. which the default keytype is for generating/rotating keys).
> 
> —
> Reply to this email directly, view it on GitHub[https://github.com/NixOS/nixpkgs/pull/554686?email_source=notifications&email_token=AADBRL2V22QC3BTXZU6QOQL5K7E3TA5CNFSNUABKM5UWIORPF5TWS5BNNB2WEL2QOVWGYUTFOF2WK43UKJSXM2LFO4XTIOJYHE3DAMRWGY4KM4TFMFZW63VGMF2XI2DPOKSWK5TFNZ2KYZTPN52GK4S7MNWGSY3L#pullrequestreview-4989602668], or unsubscribe[https://github.com/notifications/unsubscribe-auth/AADBRL3AEW7Z2Z7TRLRPNE35K7E3TAVCNFSNUABDKJSXA33TNF2G64TZHM2DKNBSG4YTMO2JONZXKZJ3GUZDAMZVGEZDINJRUF3AE].
> Triage notifications, keep track of coding agent tasks and review pull requests on the go with GitHub Mobile for iOS[https://github.com/notifications/mobile/ios/AADBRL2ABTG764SARMCBY3L5K7E3TA5CNFSNUABKM5UWIORPF5TWS5BNNB2WEL2QOVWGYUTFOF2WK43UKJSXM2LFO4XTIOJYHE3DAMRWGY4KM4TFMFZW63VGMF2XI2DPOKSWK5TFNZ2KUZTPN52GK4S7NFXXG] and Android[https://github.com/notifications/mobile/android/AADBRL723TUZK6UCE2VYGZT5K7E3TA5CNFSNUABKM5UWIORPF5TWS5BNNB2WEL2QOVWGYUTFOF2WK43UKJSXM2LFO4XTIOJYHE3DAMRWGY4KM4TFMFZW63VGMF2XI2DPOKSWK5TFNZ2K4ZTPN52GK4S7MFXGI4TPNFSA]. Download it today!
> You are receiving this because you authored the thread.
> [Tracking image][https://github.com/notifications/beacon/AADBRL5VR5Q2SOGCQOII6ST5K7E3TBFCNFSM6AAAAAC53QJXQ6WGG33NNVSW45C7OR4XAZNRKB2WY3CSMVYXKZLTORJGK5TJMV32UY3PNVWWK3TUL5UWJTYAAAAACKLHJNWKM4TFMFZW63VGMF2XI2DPOI.gif]
>
