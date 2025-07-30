From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] privatebin: 1.7.8 -> 2.0.0
Date: Wed, 30 Jul 2025 04:48:37 +0000
Message-ID: <429227.c3134841525@nixpkgs.nixlore.dev>
In-Reply-To: <429227@nixpkgs.nixlore.dev>
References: <429227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429227#issuecomment-3134841525
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This will require an entry in the changelog since it requires manual changes in the database.
> 
> The nixos module per default allows the user to perform the database migration, so I don't think most people need to anything unless they customized their instance.

You mean the privatebin module? By default most users are probably not using the database backend. Even for those who are, though, the upgrade will require manual intervention:

> If you have created your own cfg/conf.php file, please check the following entries and update them accordingly:
>
>    - section [main], key template: If set to page replace this with bootstrap5 or one of the bootstrap variants (see [cfg/conf.sample.php](https://github.com/PrivateBin/PrivateBin/blob/2.0.0/cfg/conf.sample.php#L60-L63)).
>    - section [main], key icon: If commented and you prefer the look of the blocky identicon over triangular jdenticon, uncomment the value and set it back to identicon.
>    - section [model], key class: If set to privatebin_data replace this with Filesystem and if set to privatebin_db or zerobin_db replace this with Database.
>
> If you are using the Database model class and your database user is not privileged to perform schema changes, you have to manually drop the postdate, opendiscussion, burnafterreading, attachment and attachmentname columns of the paste table and the nickname column from the comment table. If you are using SQLite before 3.35.0, which doesn't support dropping columns, you must initialize a new empty database file and either manually migrate the data or start from scratch.
