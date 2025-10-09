From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytrainer: Upgrade to webkitgtk_4_1
Date: Thu, 09 Oct 2025 12:15:55 +0000
Message-ID: <450075.c3385599606@nixpkgs.nixlore.dev>
In-Reply-To: <450075@nixpkgs.nixlore.dev>
References: <450075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450075#issuecomment-3385599606
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it does not start anyway:
```
Traceback (most recent call last):
  File "/nix/store/xbl4nd4dld7k2iqapygm7czh98chl731-pytrainer-2.2.1/bin/..pytrainer-wrapped-wrapped", line 103, in <module>
    main()
    ~~~~^^
  File "/nix/store/xbl4nd4dld7k2iqapygm7czh98chl731-pytrainer-2.2.1/bin/..pytrainer-wrapped-wrapped", line 99, in main
    pytrainer = pyTrainer()
  File "/nix/store/xbl4nd4dld7k2iqapygm7czh98chl731-pytrainer-2.2.1/lib/python3.13/site-packages/pytrainer/main.py", line 79, in __init__
    initialize_data(self.ddbb, self.environment.conf_dir)
    ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/xbl4nd4dld7k2iqapygm7czh98chl731-pytrainer-2.2.1/lib/python3.13/site-packages/pytrainer/upgrade/data.py", line 30, in initialize_data
    InstalledData(migratable_db, ddbb, LegacyVersionProvider(conf_dir), UpgradeContext(conf_dir, db_url)).update_to_current()
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/xbl4nd4dld7k2iqapygm7czh98chl731-pytrainer-2.2.1/lib/python3.13/site-packages/pytrainer/upgrade/data.py", line 62, in update_to_current
    data_state = self.get_state()
  File "/nix/store/xbl4nd4dld7k2iqapygm7czh98chl731-pytrainer-2.2.1/lib/python3.13/site-packages/pytrainer/upgrade/data.py", line 83, in get_state
    if self.is_fresh():
       ~~~~~~~~~~~~~^^
  File "/nix/store/xbl4nd4dld7k2iqapygm7czh98chl731-pytrainer-2.2.1/lib/python3.13/site-packages/pytrainer/upgrade/data.py", line 92, in is_fresh
    return self._migratable_db.is_empty()
           ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/xbl4nd4dld7k2iqapygm7czh98chl731-pytrainer-2.2.1/lib/python3.13/site-packages/pytrainer/upgrade/migratedb.py", line 55, in is_empty
    metadata.reflect()
    ~~~~~~~~~~~~~~~~^^
TypeError: MetaData.reflect() missing 1 required positional argument: 'bind'
```
