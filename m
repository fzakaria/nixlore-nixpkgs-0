From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb_{106,1011}: fix build with CMake 4
Date: Fri, 19 Sep 2025 18:40:42 +0000
Message-ID: <444160.c3313374508@nixpkgs.nixlore.dev>
In-Reply-To: <444160@nixpkgs.nixlore.dev>
References: <444160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444160#issuecomment-3313374508
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They fixed it in the main server repository, but didn’t bump the `mariadb-columnstore-engine` submodule to contain https://github.com/mariadb-corporation/mariadb-columnstore-engine/commit/cbbffb63f4e1ad35a96f1eca89ebb4347fe11d9e in the 10.* branches. That commit itself depends on previous commits, so it would be a headache to backport rather than just setting the flag. Not sure why others aren’t having the issues – maybe they disable the engine or devendor it or something; I don’t really know MariaDB.
