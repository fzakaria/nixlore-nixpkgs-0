From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.devpi-common: 4.1.1 -> 4.1.2
Date: Fri, 06 Nov 2026 12:19:54 +0000
Message-ID: <582981.c6684670250@nixpkgs.nixlore.dev>
In-Reply-To: <582981@nixpkgs.nixlore.dev>
References: <582981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582981#issuecomment-6684670250
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The devpi-web failure seems to be a misaligned test, that has been [fixed upstream](https://github.com/devpi/devpi/commit/ecd35bacd6d94103b292587ddf2599353207b7af), but not released yet:
```
copying devpi_web/config.py -> build/lib/devpi_web
copying devpi_web/indexing.py -> build/lib/devpi_web
...skipping...
            "description_content_type": 'text/markdown'},
            waithooks=True)
        r = testapp.get(api.index + '/pkg1/2.6', headers=dict(accept="text/html"))
    
        description = r.html.select('#description')
        assert len(description) == 1
>       assert description[0].decode_contents().strip().endswith("Description</h1>")
E       assert False
E        +  where False = <built-in method endswith of str object at 0x7ffff1acd1b0>('Description</h1>')
E        +    where <built-in method endswith of str object at 0x7ffff1acd1b0> = '# Description'.endswith
E        +      where '# Description' = <built-in method strip of str object at 0x7ffff1acd1b0>()
E        +        where <built-in method strip of str object at 0x7ffff1acd1b0> = '# Description'.strip
E        +          where '# Description' = decode_contents()
E        +            where decode_contents = <div id="description"># Description</div>.decode_contents

tests/test_views.py:474: AssertionError
------------------------------ Captured log setup ------------------------------
WARNING  root:log.py:110 [NOTI] [Rtx0] upstream error (URL URL('https://pypi.org/simple/') returned 404 Not Found): using stale projects list
WARNING  root:log.py:110 NOCTX No secret file provided, creating a new random secret. Login tokens issued before are invalid. Use --secretfile option to provide a persistent secret. You can >
=============================== warnings summary ===============================
```
We would need to update devpi web to fix that.
