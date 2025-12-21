From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/vaultwarden: enable TLS
Date: Sun, 21 Dec 2025 01:59:23 +0000
Message-ID: <472563.c3678352195@nixpkgs.nixlore.dev>
In-Reply-To: <472563@nixpkgs.nixlore.dev>
References: <472563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472563#issuecomment-3678352195
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd also suggest that you change commit message to `nixosTests. vaultwarden: enable TLS` to better reflect _how_ the test is fixed.

https://github.com/NixOS/nixpkgs/blob/master/nixos/README.md#commit-conventions < the commit message should look like this. [The git history](https://github.com/NixOS/nixpkgs/commits/6d405742127746290baff73aafe7ae7a11a2d2e7/nixos/tests/vaultwarden.nix) also gave me the impression I should prefix the commit with `nixos/tests/vaultwarden:`

I would change to commit header to `nixos/tests/vaultwarden: enable TLS` if that is cool with you.

> Please also run `nixpkgs-review` to demonstrate that the test is indeed fixed.

 here is the `nixpkgs-review` result
```
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs 9c742c1fd99bec4b6b0463efca4966a53ad82362:refs/nixpkgs-review/0
remote: Enumerating objects: 9, done.
remote: Counting objects: 100% (8/8), done.
remote: Compressing objects: 100% (3/3), done.
remote: Total 9 (delta 5), reused 5 (delta 5), pack-reused 1 (from 1)
Unpacking objects: 100% (9/9), 33.45 KiB | 3.72 MiB/s, done.
From https://github.com/NixOS/nixpkgs
 * [new ref]                   9c742c1fd99bec4b6b0463efca4966a53ad82362 -> refs/nixpkgs-review/0
$ git worktree add /home/palo/.cache/nixpkgs-review/pr-472563-2/nixpkgs e4e07f83de65ea49fbb7064d08904e8fa6f93c24
Preparing worktree (detached HEAD e4e07f83de65)
Updating files: 100% (50286/50286), done.
HEAD is now at e4e07f83de65 terraform-providers.vancluever_acme: 2.39.0 -> 2.40.0 (#472848)
Local evaluation for computing rebuilds
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/palo/.cache/nixpkgs-review/pr-472563-2/nixpkgs nixpkgs-overlays=/tmp/nix-shell-1715925-311884066/tmpfhkczd6z -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git checkout 9c742c1fd99bec4b6b0463efca4966a53ad82362
Previous HEAD position was e4e07f83de65 terraform-providers.vancluever_acme: 2.39.0 -> 2.40.0 (#472848)
HEAD is now at 9c742c1fd99b Merge 6d405742127746290baff73aafe7ae7a11a2d2e7 into e4e07f83de65ea49fbb7064d08904e8fa6f93c24
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/palo/.cache/nixpkgs-review/pr-472563-2/nixpkgs nixpkgs-overlays=/tmp/nix-shell-1715925-311884066/tmpfhkczd6z -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
--------- Impacted packages on 'x86_64-linux' ---------
1 package updated:
nixpkgs-manual


$ nom build --file /nix/store/n7wf34ag2lnvqsgq4hclh79qy55qyqcq-nixpkgs-review-3.5.1/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/palo/.cache/nixpkgs-review/pr-472563-2/nixpkgs nixpkgs-overlays=/tmp/nix-shell-1715925-311884066/tmpfhkczd6z' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/palo/.cache/nixpkgs-review/pr-472563-2/nixpkgs --argstr nixpkgs-config-path /tmp/nix-shell-1715925-311884066/tmp885r97_m.nix --argstr attrs-path /home/palo/.cache/nixpkgs-review/pr-472563-2/attrs.nix
these 6 derivations will be built:
  /nix/store/inghyfpbp0zfb3q8rmvalbnamlvjn1rx-python-interpreter-table.md.drv
  /nix/store/chrm2zqmav32l35w53mj5v2xxbk5rz0h-treefmt-function-locations.drv
  /nix/store/vi0g4xc5rijwa4h8qpxgl4jgh11rgihm-treefmt-functions-doc.drv
  /nix/store/w8m4fap5mxhcw7p1503jwybzpvrnwdyz-options.json.drv
  /nix/store/ar41h93cfrm47wfr7islhlbfzmld6hz0-nixpkgs-manual.drv
  /nix/store/9d0h2gwg7q1x1mc4fhjgks70qaxy7d44-review-shell.drv
these 11 paths will be fetched (14.59 MiB download, 50.26 MiB unpacked):
  /nix/store/9jixqayj11r1b2r4ikrwb3kc51innr6j-brotli-1.1.0-dev
  /nix/store/d9zbcl6qljr9n3ns30vj6iapd52x6nln-documentation-highlighter
  /nix/store/2dys201pacgbk0w66vzarciw3qqxa2y9-manual.epub
  /nix/store/gjvl8lg8znax1z3yfab58609v80xq4wv-nixdoc-3.1.0
  /nix/store/awv9li9rlh2pbgwy9z0gr03m3dl8xkpz-nixos-render-docs-0.0
  /nix/store/7856wwy94bfxrid5nzniq32l73kwq470-nixpkgs-lib-docs
  /nix/store/7vdqgvkv195hqvgg5q9n71slmfyirma4-options.json
  /nix/store/yrbr5gx2xnd3fq54fiagdz0m7w7k96kh-options.json
  /nix/store/gmc7iym0xxsq18r8yzs3j8c22c4ks7yf-python3.13-markdown-it-py-3.0.0
  /nix/store/fmxp0106b2idsvx6zs98x4bls5l9xmp0-python3.13-mdit-py-plugins-0.4.2
  /nix/store/dl7s501argjzsajjbw04cqz3i8cq5fqb-source
copying path '/nix/store/d9zbcl6qljr9n3ns30vj6iapd52x6nln-documentation-highlighter' from 'https://cache.nixos.org'
copying path '/nix/store/2dys201pacgbk0w66vzarciw3qqxa2y9-manual.epub' from 'https://cache.nixos.org'
copying path '/nix/store/7856wwy94bfxrid5nzniq32l73kwq470-nixpkgs-lib-docs' from 'https://cache.nixos.org'
copying path '/nix/store/7vdqgvkv195hqvgg5q9n71slmfyirma4-options.json' from 'https://cache.nixos.org'
copying path '/nix/store/yrbr5gx2xnd3fq54fiagdz0m7w7k96kh-options.json' from 'https://cache.nixos.org'
copying path '/nix/store/dl7s501argjzsajjbw04cqz3i8cq5fqb-source' from 'https://cache.nixos.org'
python-interpreter-table.md> building '/nix/store/inghyfpbp0zfb3q8rmvalbnamlvjn1rx-python-interpreter-table.md.drv'
copying path '/nix/store/gmc7iym0xxsq18r8yzs3j8c22c4ks7yf-python3.13-markdown-it-py-3.0.0' from 'https://cache.nixos.org'
copying path '/nix/store/9jixqayj11r1b2r4ikrwb3kc51innr6j-brotli-1.1.0-dev' from 'https://cache.nixos.org'
copying path '/nix/store/gjvl8lg8znax1z3yfab58609v80xq4wv-nixdoc-3.1.0' from 'https://cache.nixos.org'
treefmt-function-locations> building '/nix/store/chrm2zqmav32l35w53mj5v2xxbk5rz0h-treefmt-function-locations.drv'
copying path '/nix/store/fmxp0106b2idsvx6zs98x4bls5l9xmp0-python3.13-mdit-py-plugins-0.4.2' from 'https://cache.nixos.org'
options.json> building '/nix/store/w8m4fap5mxhcw7p1503jwybzpvrnwdyz-options.json.drv'
copying path '/nix/store/awv9li9rlh2pbgwy9z0gr03m3dl8xkpz-nixos-render-docs-0.0' from 'https://cache.nixos.org'
treefmt-functions-doc> building '/nix/store/vi0g4xc5rijwa4h8qpxgl4jgh11rgihm-treefmt-functions-doc.drv'
nixpkgs-manual> building '/nix/store/ar41h93cfrm47wfr7islhlbfzmld6hz0-nixpkgs-manual.drv'
nixpkgs-manual> Running phase: unpackPhase
nixpkgs-manual> unpacking source archive /nix/store/gpacgb7hcyz1siwglpjp2iqx0ryfcvg2-source
nixpkgs-manual> source root is source
nixpkgs-manual> Running phase: patchPhase
nixpkgs-manual> Running phase: updateAutotoolsGnuConfigScriptsPhase
nixpkgs-manual> Running phase: configurePhase
nixpkgs-manual> no configure script, doing nothing
nixpkgs-manual> Running phase: buildPhase
nixpkgs-manual> Running phase: installPhase
nixpkgs-manual> Running phase: fixupPhase
nixpkgs-manual> shrinking RPATHs of ELF executables and libraries in /nix/store/bsnbdr6pf22hdycm1czs2a1shdnlm62z-nixpkgs-manual
nixpkgs-manual> checking for references to /build/ in /nix/store/bsnbdr6pf22hdycm1czs2a1shdnlm62z-nixpkgs-manual...
nixpkgs-manual> patching script interpreter paths in /nix/store/bsnbdr6pf22hdycm1czs2a1shdnlm62z-nixpkgs-manual
review-shell> building '/nix/store/9d0h2gwg7q1x1mc4fhjgks70qaxy7d44-review-shell.drv'
review-shell> Running phase: buildPhase
┏━ Dependency Graph:
┃    ┌─ ✔ python-interpreter-table.md
┃    ├─ ✔ options.json
┃    │  ┌─ ✔ treefmt-function-locations
┃    ├─ ✔ treefmt-functions-doc
┃    │  ┌─ ↓ ⏸ python3.13-mdit-py-plugins-0.4.2 waiting for 1 ↓ ⏸
┃    │  ├─ ↓ ⏸ python3.13-markdown-it-py-3.0.0 waiting for 1 ↓ ⏸
┃    ├─ ↓ ⏸ nixos-render-docs-0.0
┃    ├─ ↓ ⏸ options.json waiting for 1 ↓ ⏸
┃    ├─ ↓ ⏸ documentation-highlighter waiting for 1 ↓ ⏸
┃    │  ┌─ ↓ ⏸ brotli-1.1.0 waiting for 1 ↓ ⏸
┃    ├─ ↓ ⏸ options.json
┃    ├─ ↓ ⏸ source waiting for 1 ↓ ⏸
┃    │  ┌─ ↓ ⏸ nixdoc-3.1.0 waiting for 1 ↓ ⏸
┃    ├─ ↓ ⏸ nixpkgs-lib-docs
┃    ├─ ↓ ⏸ manual.epub waiting for 1 ↓ ⏸
┃ ┌─ ✔ nixpkgs-manual ⏱ 2s
┃ ✔ review-shell
┣━━━ Builds          │ Downloads
┗━ ∑ ⏵ 0 │ ✔ 6 │ ⏸ 0 │ ↓ 0 │ ↓ 0 │ ⏸ 11 │ Finished at 02:48:13 after 6s

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/472563
--------- Report for 'x86_64-linux' ---------
1 package built:
nixpkgs-manual

Logs can be found under:
/home/palo/.cache/nixpkgs-review/pr-472563-2/logs


$ /etc/profiles/per-user/palo/bin/nom-shell --argstr local-system x86_64-linux --argstr nixpkgs-path /home/palo/.cache/nixpkgs-review/pr-472563-2/nixpkgs --argstr nixpkgs-config-path /tmp/nix-shell-1715925-311884066/tmp885r97_m.nix --argstr attrs-path /home/palo/.cache/nixpkgs-review/pr-472563-2/attrs.nix --nix-path 'nixpkgs=/home/palo/.cache/nixpkgs-review/pr-472563-2/nixpkgs nixpkgs-overlays=/tmp/nix-shell-1715925-311884066/tmpfhkczd6z' /nix/store/n7wf34ag2lnvqsgq4hclh79qy55qyqcq-nixpkgs-review-3.5.1/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix
```
