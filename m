From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pbc: init at 1.0.0
Date: Mon, 01 Sep 2025 09:59:03 +0000
Message-ID: <439102.c3241698126@nixpkgs.nixlore.dev>
In-Reply-To: <439102@nixpkgs.nixlore.dev>
References: <439102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439102#issuecomment-3241698126
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I create full file for help you : 

```
{
  lib,
  stdenv,
  fetchurl,
  gmp,
  flex,
  bison,
}:

stdenv.mkDerivation (finalAtrs:
  pname = "pbc";
  version = "1.0.0";

  src = fetchurl {
    url = "https://crypto.stanford.edu/pbc/files/${finalAtrs.pname}-${finalAtrs.version}.tar.gz";
    hash = "sha256-GCdaNnKDB3uv419EMgBJnjsZxKN1SVPaKhsvDWtZItw=";
  };

  buildInputs = [
    gmp
  ];

  nativeBuildInputs = [
    bison
    flex
  ];

  strictDeps = true;

  env = {
    LEX = "flex";
    LEXLIB = "-lfl";
    ac_cv_lib_fl_yywrap = "yes";
  };

  meta = {
    description = "Pairing-based cryptography library by Stanford";
    homepage = "https://crypto.stanford.edu/pbc/";
    license = lib.licenses.lgpl3Only;
    maintainers = with lib.maintainers; [ tphanir ]
    platforms = lib.platforms.linux;
  };
})
```

Best Regards
