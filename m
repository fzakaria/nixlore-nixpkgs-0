From: "fleaz" <fleaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/frigate: validate config at build time
Date: Sun, 03 Aug 2025 19:23:34 +0000
Message-ID: <429986.c3148647748@nixpkgs.nixlore.dev>
In-Reply-To: <429986@nixpkgs.nixlore.dev>
References: <429986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429986#issuecomment-3148647748
X-GitHub-Login: fleaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deployed on two of my Frigaet setups:
One worked flawlessly and I tested valid and invalid configs. Works like a charme :)

The other setup couldn't be build, neither with or without checkConfig enabled, because the config contained imports to external files (mmodels), and therefore the config derivation on my remote builder exited with a FIlenNotFound Exception:
```
homer.vpn.fleaz.me | error: build of '/nix/store/bkf9v75hqlhij7wgl1za64qhw318fb95-frigate-config.drv' on 'ssh://fleaz@remotebuilder' failed: builder for '/nix/store/bkf9v75hqlhij7wgl1za64qhw318fb95-frigate-config.drv' failed with exit code 1;
homer.vpn.fleaz.me |        last 25 log lines:
homer.vpn.fleaz.me |        >   File "<frozen runpy>", line 88, in _run_code
homer.vpn.fleaz.me |        >   File "/nix/store/jxkf1qgkqbhzbkxhpd8ibmcgm5mr4j27-frigate-0.15.2/lib/python3.12/site-packages/frigate/__main__.py", line 64, in <module>
homer.vpn.fleaz.me |        >     main()
homer.vpn.fleaz.me |        >   File "/nix/store/jxkf1qgkqbhzbkxhpd8ibmcgm5mr4j27-frigate-0.15.2/lib/python3.12/site-packages/frigate/__main__.py", line 35, in main
homer.vpn.fleaz.me |        >     config = FrigateConfig.load(install=True)
homer.vpn.fleaz.me |        >              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
homer.vpn.fleaz.me |        >   File "/nix/store/jxkf1qgkqbhzbkxhpd8ibmcgm5mr4j27-frigate-0.15.2/lib/python3.12/site-packages/frigate/config/config.py", line 657, in load
homer.vpn.fleaz.me |        >     return FrigateConfig.parse(f, **kwargs)
homer.vpn.fleaz.me |        >            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
homer.vpn.fleaz.me |        >   File "/nix/store/jxkf1qgkqbhzbkxhpd8ibmcgm5mr4j27-frigate-0.15.2/lib/python3.12/site-packages/frigate/config/config.py", line 685, in parse
homer.vpn.fleaz.me |        >     return cls.parse_object(config, **context)
homer.vpn.fleaz.me |        >            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
homer.vpn.fleaz.me |        >   File "/nix/store/jxkf1qgkqbhzbkxhpd8ibmcgm5mr4j27-frigate-0.15.2/lib/python3.12/site-packages/frigate/config/config.py", line 695, in parse_object
homer.vpn.fleaz.me |        >     return cls.model_validate(
homer.vpn.fleaz.me |        >            ^^^^^^^^^^^^^^^^^^^
homer.vpn.fleaz.me |        >   File "/nix/store/i75fviw8aqz82b2yabqpq9hr390gzdzy-python3.12-pydantic-2.11.7/lib/python3.12/site-packages/pydantic/main.py", line 705, in model_validate
homer.vpn.fleaz.me |        >     return cls.__pydantic_validator__.validate_python(
homer.vpn.fleaz.me |        >            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
homer.vpn.fleaz.me |        >   File "/nix/store/jxkf1qgkqbhzbkxhpd8ibmcgm5mr4j27-frigate-0.15.2/lib/python3.12/site-packages/frigate/detectors/detector_config.py", line 97, in __init__
homer.vpn.fleaz.me |        >     **load_labels(config.get("labelmap_path", "/nix/store/jxkf1qgkqbhzbkxhpd8ibmcgm5mr4j27-frigate-0.15.2/share/frigate/labelmap.txt")),
homer.vpn.fleaz.me |        >       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
homer.vpn.fleaz.me |        >   File "/nix/store/jxkf1qgkqbhzbkxhpd8ibmcgm5mr4j27-frigate-0.15.2/lib/python3.12/site-packages/frigate/util/builtin.py", line 127, in load_labels
homer.vpn.fleaz.me |        >     with open(path, "r", encoding=encoding) as f:
homer.vpn.fleaz.me |        >          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
homer.vpn.fleaz.me |        > FileNotFoundError: [Errno 2] No such file or directory: '/var/lib/frigate/models/coco_91cl_bkgr.txt'
homer.vpn.fleaz.me |        For full logs, run 'nix log /nix/store/bkf9v75hqlhij7wgl1za64qhw318fb95-frigate-config.drv'.
```
