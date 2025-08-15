From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uv: 0.8.6 -> 0.8.11
Date: Fri, 15 Aug 2025 19:44:00 +0000
Message-ID: <432133.c3192551977@nixpkgs.nixlore.dev>
In-Reply-To: <432133@nixpkgs.nixlore.dev>
References: <432133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432133#issuecomment-3192551977
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Do you think of any reason a user would like to provide a specific version/variant of the uv binary?
> 
> The `--with` that [this changelog](https://github.com/astral-sh/uv/releases/tag/0.8.7) points at allows for different uv python modules (and thereby binaries) to be installed in the project.
> 
> ```
> $ uv run --with uv==0.8.7 python -c "import uv; print(uv.find_uv_bin())"
> /Users/ben/.cache/uv/archive-v0/jMT09b3iUDPdxVVVGd_qw/bin/uv
> 
> $ PYTHONPATH=./result/lib/python3.13/site-packages/ python 
> Python 3.12.11 (main, Jun  3 2025, 15:41:47) [Clang 19.1.7 ] on darwin
> Type "help", "copyright", "credits" or "license" for more information.
> >>> import uv
> >>> uv.find_uv_bin()
> '$HOME/coding/nixpkgs/result/bin/uv'
> ```

What about inserting it at the beginning of the list?
