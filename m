From: "derjohn" <derjohn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jameica: Migration Issues with plugin "hibiscus" from 2.10 to 2.12
Date: Wed, 21 Jan 2026 07:53:48 +0000
Message-ID: <469580.c3776650355@nixpkgs.nixlore.dev>
In-Reply-To: <469580@nixpkgs.nixlore.dev>
References: <469580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469580#issuecomment-3776650355
X-GitHub-Login: derjohn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected a little further and found out:

If I start jameica packages 2.12.0 packaged with nixos it creates a "mv" file .jameica//hibiscus/h2db/hibiscus.mv.db , which is a MVStore Backend for H2 DB. The file is rather small (30 KB), while the non-MV file .jameica//hibiscus/h2db/hibiscus.db is something like 30MB in my case. 

Furthermore the .jameica/cfg/de.willuhn.jameica.hbci.rmi.HBCIDBService.properties  get a property called database.driver.h2.encryption.algorithm=AES .

The behavior is different if I use the willuhn upstream version. I suspect there is an unwanted collateral DB migration happening, maybe with a wrong DB format or with a wrong encryption format. And that mayy have to do with different Java libs for H2 ....

BTW: Did you notice https://github.com/NixOS/nixpkgs/pull/364094 ? @r3dl3g
