From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: calibre: ebook-edit and ebook-viewer do not run
Date: Fri, 26 Sep 2025 10:28:45 +0000
Message-ID: <445670.c3337997895@nixpkgs.nixlore.dev>
In-Reply-To: <445670@nixpkgs.nixlore.dev>
References: <445670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445670#issuecomment-3337997895
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for me 'calibre' doesn't start with
```bash
> calibre
Traceback (most recent call last):
  File "/nix/store/xwjsnjchgb97xm1qddcvxzp2mshjw2x1-calibre-8.7.0/bin/.calibre-wrapped", line 21, in <module>
    from calibre.gui_launch import calibre
  File "/nix/store/xwjsnjchgb97xm1qddcvxzp2mshjw2x1-calibre-8.7.0/lib/calibre/calibre/__init__.py", line 39, in <module>
    initialize_calibre()
    ~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/xwjsnjchgb97xm1qddcvxzp2mshjw2x1-calibre-8.7.0/lib/calibre/calibre/startup.py", line 147, in initialize_calibre
    set_translators()
    ~~~~~~~~~~~~~~~^^
  File "/nix/store/xwjsnjchgb97xm1qddcvxzp2mshjw2x1-calibre-8.7.0/lib/calibre/calibre/utils/localization.py", line 317, in set_translators
    q = translator_for_lang(lang)
  File "/nix/store/xwjsnjchgb97xm1qddcvxzp2mshjw2x1-calibre-8.7.0/lib/calibre/calibre/utils/localization.py", line 232, in translator_for_lang
    mpath = get_lc_messages_path(lang)
  File "/nix/store/xwjsnjchgb97xm1qddcvxzp2mshjw2x1-calibre-8.7.0/lib/calibre/calibre/utils/localization.py", line 126, in get_lc_messages_path
    if lang in available_translations():
               ~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/xwjsnjchgb97xm1qddcvxzp2mshjw2x1-calibre-8.7.0/lib/calibre/calibre/utils/localization.py", line 24, in available_translations
    stats = msgpack_loads(f.read())
  File "/nix/store/xwjsnjchgb97xm1qddcvxzp2mshjw2x1-calibre-8.7.0/lib/calibre/calibre/utils/serialize.py", line 106, in msgpack_loads
    import msgpack
ModuleNotFoundError: No module named 'msgpack'

> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.7, NixOS, 25.11 (Xantusia), 25.11.20250919.8eaee11`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/081zspnjiwbq85jqhx89gkk2nbyrfg3y-source`
```
