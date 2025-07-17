From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] srcOnly: differentiate between computed and passed `drvAttrs` via `overrideAttrs`
Date: Thu, 17 Jul 2025 23:28:34 +0000
Message-ID: <425937.c3085825557@nixpkgs.nixlore.dev>
In-Reply-To: <425937@nixpkgs.nixlore.dev>
References: <425937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425937#issuecomment-3085825557
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm sort of shocked at the darwin mass rebuild. Do you have a sense of where that's coming from, @sternenseemann?

As far as I could tell, this almost exclusively stems from `srcOnly nodejs` on darwin which has a big reverse dependency closure. As https://github.com/NixOS/nixpkgs/commit/fe592efe24e32cd5a8077e2cae810ba8b497b0c4 shows, this PR fixes the duplication of `__impureHostDeps` (which presumably is set by some sort of stdenv adapter like mechanism) which I can't see causing any failures.

nix-diff for yt-dlp
```
- /nix/store/9j7mp7wsfq1f1xmsg02yh63jpqlc2svf-yt-dlp-2025.6.30.drv:{out}
+ /nix/store/m9nldy27x6vh9as9j6wxwnax16yyv1dv-yt-dlp-2025.6.30.drv:{out}
• The input derivation named `python3.13-curl-cffi-0.11.1` differs
  - /nix/store/ymks8y1bh9vf6idhqjc9z62k0j58nli1-python3.13-curl-cffi-0.11.1.drv:{out}
  + /nix/store/j82ibcph4rj14lx4l3iy1g26w0ppfba3-python3.13-curl-cffi-0.11.1.drv:{out}
  • The input derivation named `python3.13-fastapi-0.115.12` differs
    - /nix/store/j0ndnm49bmsmcq8f6v1wpyrfdksz73g7-python3.13-fastapi-0.115.12.drv:{out}
    + /nix/store/5pcd4xxg7c2f1vj3c497g0a4k14z0db4-python3.13-fastapi-0.115.12.drv:{out}
    • The input derivation named `python3.13-fastapi-cli-0.0.7` differs
      - /nix/store/7s9yyschaxx0jdjbkw9p9nnr146kx3cj-python3.13-fastapi-cli-0.0.7.drv:{out}
      + /nix/store/lvj2g31mji5bbxgm3ayz311j3rwfvrq4-python3.13-fastapi-cli-0.0.7.drv:{out}
      • The input derivation named `python3.13-rich-toolkit-0.14.6` differs
        - /nix/store/61y1y971zq6nd3jnfvhfyynllb84867y-python3.13-rich-toolkit-0.14.6.drv:{out}
        + /nix/store/4pg5b0mq2igghwpgwf9m743vbvmdy712-python3.13-rich-toolkit-0.14.6.drv:{out}
        • The input derivation named `python3.13-inline-snapshot-0.23.0` differs
          - /nix/store/sakn86dygn3yhvclhr65j2hskffm9wlk-python3.13-inline-snapshot-0.23.0.drv:{out}
          + /nix/store/llj86acb8mzmf5vxpb0jh89bfbsj4n0g-python3.13-inline-snapshot-0.23.0.drv:{out}
          • The input derivation named `pyright-1.1.402` differs
            - /nix/store/69bc13xxiw4kjadzkmmlwz495f9nybss-pyright-1.1.402.drv:{out}
            + /nix/store/livz7fzf37wsb1si6wwyb6cygzq9pk3s-pyright-1.1.402.drv:{out}
            • The input derivation named `npm-config-hook` differs
              - /nix/store/ydapxm5iriaw9jksvkgwsdirpqhh0lna-npm-config-hook.drv:{out}
              + /nix/store/m8993sj4dzh1a7ghjbfmyc1dx74z2gpk-npm-config-hook.drv:{out}
              • The input derivation named `nodejs-22.17.0-source` differs
                - /nix/store/j7q68f2p20w2sl46b48vw3yliv073rar-nodejs-22.17.0-source.drv:{out}
                + /nix/store/a00zfv4z6k2l06ml36jwldvqcv0j5x1b-nodejs-22.17.0-source.drv:{out}
                • The environments do not match:
                    __impureHostDeps=''
                    /bin/sh /usr/lib/libSystem.B.dylib /usr/lib/system/libunc.dylib /dev/zero /dev/random /dev/urandom /bin/sh← ←←/bin/sh←← ←←/usr/lib/libSystem.B.dylib←← ←←/usr/lib/system/libunc.dylib←← ←←/dev/zero←← ←←/dev/random←← ←←/dev/urandom←← ←←/bin/sh←
                ''
              • Skipping environment comparison
            • The input derivation named `pyright-1.1.402-npm-deps` differs
              - /nix/store/i1kwfmgqfx5rqqnyv0yzhspzi5sxpzbi-pyright-1.1.402-npm-deps.drv:{out}
              + /nix/store/8py8mf8iri0a5l0vyg5yj7nw6svkgr55-pyright-1.1.402-npm-deps.drv:{out}
              • The input derivation named `pyright-internal-1.1.402` differs
                - /nix/store/ishy3czfincjcazzjxlcfiaxpbnm7aiz-pyright-internal-1.1.402.drv:{out}
                + /nix/store/fh0bi8m7xsj7c2636r371g2i87jjds4g-pyright-internal-1.1.402.drv:{out}
                • Input derivations differ but have already been compared
                    npm-config-hook
                • Skipping environment comparison
              • The input derivation named `pyright-root-1.1.402` differs
                - /nix/store/5ynb1a8rvrww37hjmslg1a46w45lqs4v-pyright-root-1.1.402.drv:{out}
                + /nix/store/1lsl40nsccmiaqp34ik8kgy8qwa62mda-pyright-root-1.1.402.drv:{out}
                • Input derivations differ but have already been compared
                    npm-config-hook
                • Skipping environment comparison
              • Skipping environment comparison
            • Input derivations differ but have already been compared
                pyright-internal-1.1.402
                pyright-root-1.1.402
            • Skipping environment comparison
          • Skipping environment comparison
        • Skipping environment comparison
      • Skipping environment comparison
    • Input derivations differ but have already been compared
        python3.13-inline-snapshot-0.23.0
    • Skipping environment comparison
  • Skipping environment comparison
• Skipping environment comparison
```
