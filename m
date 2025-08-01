From: "elfenermarcell" <elfenermarcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edmarketconnector: do not add word "installPhase" to args
Date: Fri, 01 Aug 2025 10:24:49 +0000
Message-ID: <427415.c3144070308@nixpkgs.nixlore.dev>
In-Reply-To: <427415@nixpkgs.nixlore.dev>
References: <427415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427415#issuecomment-3144070308
X-GitHub-Login: elfenermarcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually it does need to be removed, because if we look inside the generated wrapper:
before:
```
exec "/nix/store/xxkigfh0cz72l5fxnxk11qlhk30pf5lf-python3-3.13.5-env/bin/python"  /nix/store/mxw321qmyzwy5iqc78fq6canf72n7l02-source/EDMarketConnector.py installPhase "$@"
```
with this PR:
```
exec "/nix/store/xxkigfh0cz72l5fxnxk11qlhk30pf5lf-python3-3.13.5-env/bin/python"  /nix/store/mxw321qmyzwy5iqc78fq6canf72n7l02-source/EDMarketConnector.py "$@"
```
The `"$@"` gets added automatically. (Though github's copy button covers it...)
