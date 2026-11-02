From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] singularity: 4.4.1 -> 4.4.2
Date: Mon, 02 Nov 2026 10:18:21 +0000
Message-ID: <528612.r5735040351@nixpkgs.nixlore.dev>
In-Reply-To: <528612@nixpkgs.nixlore.dev>
References: <528612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528612#pullrequestreview-5735040351
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I confirmed that the new way of patching doesn't change the upstream's user path semantics (`$PATH:<system path>`).
```
$ grep /run/wrappers/bin /nix/store/jpvza9c4kl7058869s04kbs3qj3b7yqv-singularity-ce-4.4.2/etc/singularity/singularity.conf 
root search path = /run/wrappers/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/nix/store/kwyi4bq5s2qgwbhz6cs4gjy57c2zdxws-bash-interactive-5.3p20/bin:/nix/store/cb987zkxvsv0490753ilrvn5yk7ylgxi-coreutils-9.12/bin:/nix/store/b1r6yxf198cjfk0sfxh6m6075j0fyhk7-cryptsetup-2.8.8-bin/bin:/nix/store/v55pnk6hmykw3jsk117iw9yc09sq4429-fakeroot-1.38.1/bin:/nix/store/6pqmc0mfhwbcyi4g0npvnizmcmqqxsqw-e2fsprogs-1.47.4-fuse2fs/bin:/nix/store/fkz7zn1a0yiryf9kri2yh1s12k1sv557-go-1.26.10/bin:/nix/store/5fj5il2383k7zrc3kq6h70fzcmk1ndlr-mount-util-linux-2.42.4/bin:/nix/store/986sr0g2d92gsnrjn0kvb6gnxfmw8srg-squashfs-tools-4.7.5/bin:/nix/store/ddmsnalk8m3hbbpcs1rjfd1mdnmsqljk-squashfuse-0.6.3/bin:/nix/store/hf1i6x87nfj56ljl3hwqmffscnw7d4ck-nvidia-docker/bin
user search path = $PATH:/run/wrappers/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/nix/store/kwyi4bq5s2qgwbhz6cs4gjy57c2zdxws-bash-interactive-5.3p20/bin:/nix/store/cb987zkxvsv0490753ilrvn5yk7ylgxi-coreutils-9.12/bin:/nix/store/b1r6yxf198cjfk0sfxh6m6075j0fyhk7-cryptsetup-2.8.8-bin/bin:/nix/store/v55pnk6hmykw3jsk117iw9yc09sq4429-fakeroot-1.38.1/bin:/nix/store/6pqmc0mfhwbcyi4g0npvnizmcmqqxsqw-e2fsprogs-1.47.4-fuse2fs/bin:/nix/store/fkz7zn1a0yiryf9kri2yh1s12k1sv557-go-1.26.10/bin:/nix/store/5fj5il2383k7zrc3kq6h70fzcmk1ndlr-mount-util-linux-2.42.4/bin:/nix/store/986sr0g2d92gsnrjn0kvb6gnxfmw8srg-squashfs-tools-4.7.5/bin:/nix/store/ddmsnalk8m3hbbpcs1rjfd1mdnmsqljk-squashfuse-0.6.3/bin:/nix/store/hf1i6x87nfj56ljl3hwqmffscnw7d4ck-nvidia-docker/bin
```
Image building and running also works:
```
$ nix run github:NixOS/nixpkgs/refs/pull/528612/head#singularity -- exec $(nix --refresh build --no-link --print-out-paths github:NixOS/nixpkgs/refs/pull/528612/head#singularity.tests.image-hello-cowsay) hello
INFO:    Mounting image with FUSE.
WARNING: passwd file doesn't exist in container, not updating
WARNING: group file doesn't exist in container, not updating
Hello, world!
```

Reviewed-by: ShamrockLee <ShamrockLee@users.noreply.github.com>
