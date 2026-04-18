From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libldac-dec: wireplumber crashes when receiving ldac audio over bluetooth
Date: Sat, 18 Apr 2026 01:15:47 +0000
Message-ID: <511056.c4272268241@nixpkgs.nixlore.dev>
In-Reply-To: <511056@nixpkgs.nixlore.dev>
References: <511056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511056#issuecomment-4272268241
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Slightly better backtrace with debuginfo:
```
(gdb) bt
#0  set_output_pcm_ldac (p_sfinfo=p_sfinfo@entry=0x5c6852f6c538, pp_pcm=pp_pcm@entry=0x0, format=format@entry=LDAC_SMPL_FMT_F32, nlnn=<optimized out>)
    at src/setpcm_ldac.c:305
#1  0x00007c5ab3bd2c13 in ldaclib_decode (hData=0x5c6852f6c510,
    p_stream=p_stream@entry=0x5c6852ffd604 "\240\203\355\370Eў\260\310", <incomplete sequence \361>, ap_pcm=0x0, frame_length=frame_length@entry=657,
    p_nbytes_used=p_nbytes_used@entry=0x7c5ac8b699b0, sample_format=sample_format@entry=LDAC_SMPL_FMT_F32) at src/ldaclib_api.c:898
#2  0x00007c5ab3bd366b in ldacBT_decode (hLdacBT=0x5c68538ecff0, p_bs=0x5c6852ffd601 "\2523`\240\203\355\370Eў\260\310", <incomplete sequence \361>,
    p_pcm=0x5c6853a7b690 "", fmt=LDACBT_SMPL_FMT_F32, bs_bytes=660, used_bytes=0x7c5ac8b699b0, wrote_bytes=0x7c5ac8b699b4) at src/ldacBT_api.c:826
#3  0x00007c5ab3bef696 in codec_decode () from /nix/store/xsjsm7qi95cqywbinln734d3hy07j86f-pipewire-1.6.2/lib/spa-0.2/bluez5/libspa-codec-bluez5-ldac.so
#4  0x00007c5ab3df1926 in add_data () from /nix/store/xsjsm7qi95cqywbinln734d3hy07j86f-pipewire-1.6.2/lib/spa-0.2/bluez5/libspa-bluez5.so
#5  0x00007c5acb8a9816 in loop_iterate () from /nix/store/xsjsm7qi95cqywbinln734d3hy07j86f-pipewire-1.6.2/lib/spa-0.2/support/libspa-support.so
#6  0x00007c5ad9d93da3 in do_loop () from /nix/store/xsjsm7qi95cqywbinln734d3hy07j86f-pipewire-1.6.2/lib/libpipewire-0.3.so.0
#7  0x00007c5ad9be2d53 in start_thread () from /nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libc.so.6
#8  0x00007c5ad9c6a63c in __clone3 () from /nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libc.so.6
```
