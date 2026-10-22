From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: bcachefs-tools
Date: Thu, 22 Oct 2026 19:07:49 +0000
Message-ID: <458071.c6349018138@nixpkgs.nixlore.dev>
In-Reply-To: <458071@nixpkgs.nixlore.dev>
References: <458071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458071#issuecomment-6349018138
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siraben Can confirm that resolves the issue.
Though I worry the core issue is more of a systemic one.

@raboof Reading and closing seem fine, it's the open for writing that fails:

```
> nix build .#bcachefs-tools --print-build-logs
...
bcachefs-tools> shrinking /nix/store/myvvhwp09dxms6s6qlsaibi28fffwl2b-bcachefs-tools-1.32.1/sbin/bcachefs
bcachefs-tools> patching ELF file '/nix/store/myvvhwp09dxms6s6qlsaibi28fffwl2b-bcachefs-tools-1.32.1/sbin/bcachefs'
bcachefs-tools> YYY closing
bcachefs-tools> removing directory '/nix/store/myvvhwp09dxms6s6qlsaibi28fffwl2b-bcachefs-tools-1.32.1/lib' from RPATH
bcachefs-tools> YYY closing
bcachefs-tools> YYY closing
bcachefs-tools> YYY closing
bcachefs-tools> YYY closing
bcachefs-tools> YYY closing
bcachefs-tools> YYY closing
bcachefs-tools> YYY closing
bcachefs-tools> YYY closing
bcachefs-tools> YYY closing
bcachefs-tools> YYY closing
bcachefs-tools> YYY closing
bcachefs-tools> YYY closing
bcachefs-tools> YYY closing
bcachefs-tools> new rpath is '/nix/store/mb7mg1gm6flzbd7smd0jjalgkwb3y8r3-liburcu-0.15.2/lib:/nix/store/vpsisykh3x3sbamgh01bxg1l9s8hkazf-keyutils-1.6.3-lib/lib:/nix/store/9c1i1vqbbgkwcny9sjivajw9hqbz3pm0-systemd-minimal-libs-257.10/lib:/nix/store/ghql042kcjpc52l33cmvhmpf7wbnnbpv-libaio-0.3.113/lib:/nix/store/xydas3659dxibh9rv4ic3lnrmrs5pg6a-lz4-1.10.0-lib/lib:/nix/store/bkgdx447vgc3jbmsvb5rzbgfqaw42hbq-libsodium-1.0.20/lib:/nix/store/56xpm119bfb76bv7z2lqwa0h4g4a6kca-util-linux-minimal-2.41.1-lib/lib:/nix/store/b2j1dw0912zwa4ywsqq1jb2dx02jb62q-zstd-1.5.7/lib:/nix/store/mrmm3hc3s1f6wnszxnwqfxvxhbchqbbi-zlib-1.3.1/lib:/nix/store/dska0s3gxxd8azbsn85pwm6xcqhivldw-glibc-2.40-66/lib:/nix/store/5mrjwd9bjq9qy7mr0sbz54d5l58vyk39-gcc-14.3.0-lib/lib'
bcachefs-tools> writing /nix/store/myvvhwp09dxms6s6qlsaibi28fffwl2b-bcachefs-tools-1.32.1/sbin/bcachefs
bcachefs-tools> patchelf: open: Text file busy
```

Somehow, the binary is still busy from the `bcachefs completions` calls, even though they've already exited by the time `patchelf` runs.
