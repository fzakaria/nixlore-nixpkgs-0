From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab: manual PostgreSQL upgrade instructions missing
Date: Thu, 04 Sep 2025 17:54:54 +0000
Message-ID: <439974.c3254868980@nixpkgs.nixlore.dev>
In-Reply-To: <439974@nixpkgs.nixlore.dev>
References: <439974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439974#issuecomment-3254868980
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no GitLab internal PostgreSQL instance. The warning you mentioned (`PostgreSQL >= 16 is required to run GitLab 18. Follow the instructions in the manual section for upgrading PostgreSQL here: https://nixos.org/manual/nixos/stable/index.html#module-services-postgres-upgrading`) is actually an assertion, that means that you system config won't evaluate with 25.05 as channel/flake input. So, you need to first update your local PostgreSQL instance to at least version 16 before trying again to update to NixOS 25.05. The structure of the PostgreSQL module chagned since then, so please use the 24.05 manual for reference on how to update (https://github.com/NixOS/nixpkgs/blob/nixos-24.05/nixos/modules/services/databases/postgresql.md, it's not rendered anymore as it's not supported for a relatively long time). 

I expect this to work and I see no bug with NixOS here. I will close, but feel free to re-open if this doesn't work.
