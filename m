From: "sylvesterroos" <sylvesterroos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/immich: include DB port in Postgres DB_URL for unix socket
Date: Fri, 10 Jul 2026 19:28:06 +0000
Message-ID: <481056.c4938797153@nixpkgs.nixlore.dev>
In-Reply-To: <481056@nixpkgs.nixlore.dev>
References: <481056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481056#issuecomment-4938797153
X-GitHub-Login: sylvesterroos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because the Unix socket seems to be dependent on the port as well. Without this addition, Immich does not want to connect to my Postgres instance listening on port 5431.

The socket seems to reflect this:
```
# ls -al /run/postgresql/
total 4
drwxr-xr-x  2 postgres postgres  80 Jul  9 16:41 .
drwxr-xr-x 40 root     root     940 Jul  9 16:45 ..
srwxrwxrwx  1 postgres postgres   0 Jul 10 20:43 .s.PGSQL.5431
-rw-r-----  1 postgres postgres  62 Jul 10 20:43 .s.PGSQL.5431.lock
```
