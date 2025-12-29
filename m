From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maestral-gui: 1.9.5 -> 1.9.8
Date: Mon, 29 Dec 2025 15:12:24 +0000
Message-ID: <468895.r3616106449@nixpkgs.nixlore.dev>
In-Reply-To: <468895@nixpkgs.nixlore.dev>
References: <468895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468895#pullrequestreview-3616106449
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Starting the GUI app fails for me, works on previous commit. Most likely this is why the test fails too.

Looks like now it requires a config file.
```console
nixpkgs ❯ result/bin/maestral_qt
Traceback (most recent call last):
  File "/nix/store/w5n949f89as7yrs6vyf270l68whzsdcm-maestral-qt-1.9.8/bin/.maestral_qt-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/w5n949f89as7yrs6vyf270l68whzsdcm-maestral-qt-1.9.8/lib/python3.13/site-packages/maestral_qt/__main__.py", line 20, in main
    run(parsed_args.config_name)
    ~~~^^^^^^^^^^^^^^^^^^^^^^^^^
TypeError: run() missing 1 required positional argument: 'start_result'
```
`meta.changelog` is broken and points to a different repo than the src.
