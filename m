From: "skiinganchor" <skiinganchor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql: not possible to upgrade from postgres 16 to 17 (new default on NixOS 25.11)
Date: Sat, 28 Feb 2026 13:36:31 +0000
Message-ID: <476263.c3977177503@nixpkgs.nixlore.dev>
In-Reply-To: <476263@nixpkgs.nixlore.dev>
References: <476263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476263#issuecomment-3977177503
X-GitHub-Login: skiinganchor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If someone land in this issue, my steps to solve were:

1. Backup
1. Switch to the newer version using `services.postgresql.package`
1. Run:

   ```sh
   sudo systemctl stop postgresql
   sudo -u postgres -i
   cd /var/lib/postgresql
   pg_upgrade \
    -b "$(nix build --no-link --print-out-paths nixpkgs#postgresql_16.out)/bin" \
    -B /run/current-system/sw/bin \
    -d /var/lib/postgresql/16 \
    -D /var/lib/postgresql/17 \
    -o "-c unix_socket_directories=/run/postgresql" \
    -O "-c unix_socket_directories=/run/postgresql"
   exit
   sudo systemctl start postgresql
   ```

   You should see upgrade complete.

1. Check all data is there
1. Run: `sudo -u postgres /run/current-system/sw/bin/vacuumdb --all --analyze-in-stages`
1. Cleanup old data:
   ```sh
   sudo -u postgres -i
   cd /var/lib/postgresql
   ./delete_old_cluster.sh
   ```
