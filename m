From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckdb: 1.4.4 -> 1.5.1, disable iejoin tests on darwin
Date: Sat, 11 Apr 2026 16:57:32 +0000
Message-ID: <505056.c4229804854@nixpkgs.nixlore.dev>
In-Reply-To: <505056@nixpkgs.nixlore.dev>
References: <505056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505056#issuecomment-4229804854
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that this broke `python3Packages.ibis-framework`:
```
        try:
            result = self.con.sql(query)
        except duckdb.CatalogException:
            raise exc.TableNotFound(table_name)
        else:
>           meta = result.fetch_arrow_table()
                   ^^^^^^^^^^^^^^^^^^^^^^^^^^
E           SystemError: <built-in function __import__> returned a result with an exception set

ibis/backends/duckdb/__init__.py:332: SystemError
```
Can you have a look @cameronraysmith please?
