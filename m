From: "Lukezi104" <Lukezi104@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?rime-wanxiang:_emoji_candidates_and_=E7=AE=80=E4=BD=93=E2=86=92?= =?utf-8?q?=E9=80=9A=E7=B9=81/=E6=B8=AF=E7=B9=81/=E8=87=BA=E7=B9=81_have_n?= =?utf-8?q?o_effect?=
Date: Mon, 07 Dec 2026 04:32:39 +0000
Message-ID: <598597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598597
X-GitHub-Login: Lukezi104
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**AI disclosure:** the commands and outputs below are from my own machine; the cause analysis under “Additional context” was drafted by an AI assistant. I'm not a developer, so I can't verify that analysis, but the patch suggested there does make both switches work on my machine.

### Nixpkgs version

- 26.11 (nixos-26.11, nixpkgs rev `ddb397f`)

### Describe the bug

I use `rime-wanxiang` as the Rime data directory for `fcitx5-rime`:

```nix
pkgs.fcitx5-rime.override { rimeDataPkgs = [ pkgs.rime-data pkgs.rime-wanxiang ]; }
```

Two switches of the 万象拼音 schema have a reproducible problem: 「表情」 (emoji candidates) and 「简体 → 通繁/港繁/臺繁」. They toggle and are persisted, but the candidates never change and the text stays simplified. The other switches in the same submenu (「中标/英标」「半角/全角」「原编码/有声调/无声调」「简码」「注释」「提示」「大字集/小字集」「词组先/单字先」「英文」) work as expected, so the problem seems limited to the two that go through OpenCC.

Versions: `rime-wanxiang` 18.1.14 (taken from `nixos-unstable`), `fcitx5-rime` 5.1.16.

### Steps to reproduce

1. `nix build nixpkgs#rime-wanxiang && ls result/share/rime-data/opencc/wanxiang/`
   → only `.txt` files (`emoji.txt`, `STPhrases.txt`, `STCharacters.txt`, …), no `.ocd2`.
2. Build `fcitx5-rime` with that data, select 中州韵, enable 「表情」 in the 万象拼音 submenu of the tray (or with ``Ctrl+` ``), then type `shu` / `shengqi`.
   → no emoji candidates appear.
3. `journalctl --user -b | grep simplifier`
   → the error shown below.

### Expected behaviour

Turning the switch on should add emoji candidates / convert the text to traditional Chinese.

### Screenshots

_No response_

### Relevant log output

```console
$ journalctl --user -b | grep simplifier
… fcitx5[…]: E… simplifier.cc:50] opencc config not found: /nix/store/…-fcitx5-rime-5.1.16/share/rime-data/opencc/wanxiang_emoji.json

# in.txt contains 汉语 / 头发
$ opencc -c /nix/store/…-fcitx5-rime-5.1.16/share/rime-data/opencc/wanxiang_s2t.json -i in.txt
wanxiang/STPhrases.ocd2 (searched: …/share/rime-data/opencc/, ., …) not found or not accessible.
```

### Additional context (AI-assisted, unverified)

The suggestion was that the packaged JSONs (`opencc/wanxiang_emoji.json`, `wanxiang_s2t.json`, …, which refer to `wanxiang/*.ocd2`) do not match the shipped files, and that upstream generates the `.ocd2` dictionaries only in its release workflow (`.github/workflows/scripts/openccset.py`), so a git snapshot alone may not be directly usable. A candidate fix in `package.nix`:

```nix
nativeBuildInputs = [ opencc ];
postInstall = ''
  chmod -R u+w $out/share/rime-data/opencc
  for txt in $out/share/rime-data/opencc/wanxiang/*.txt; do
    case "$txt" in */Custom_*) continue ;; esac
    opencc_dict -i "$txt" -o "''${txt%.txt}.ocd2" -f text -t ocd2
  done
'';
```

I cannot judge whether this is the right approach. If the raw git snapshot is intentional, feel free to close this.

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.7, NixOS, 26.11 (Zokor), 26.11.20261202.ddb397f`
 - multi-user?: `yes`
 - sandbox?: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/20f0xzpzcavf2jd768lkr8w958c1bykc-source`
```

### Notify maintainers

@rc-zb (from `meta.maintainers`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/598597
