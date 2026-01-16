From: "cubezucker" <cubezucker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tandoor-recipes: django password authentication failed
Date: Fri, 16 Jan 2026 08:29:12 +0000
Message-ID: <478444.c3758750203@nixpkgs.nixlore.dev>
In-Reply-To: <478444@nixpkgs.nixlore.dev>
References: <478444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478444#issuecomment-3758750203
X-GitHub-Login: cubezucker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to fix it myself. :-)

The problem for this bug was that my postgresql password was md5 hashed, which postgresql 17 does not support anymore. I needed to change the hash algorithm to SCRAM for the user:
```
sudo -u postgres psql <<'EOF'
ALTER ROLE tandoor SET password_encryption = 'scram-sha-256';
\password tandoor
EOF
```
After restarting postgres and tandoor with `sudo systemctl restart postgresql tandoor-recipes` the website worked again, but showed the setup wizard. So I went back to the CLI.

There were two postgresql databases installed: 16 and 17
After comparing some tables it was clear that the 17 one was a fresh install and 16 inherited my actual data. Also the 17 one had additional tables.
```
# Start postgresql 16 server on different port
sudo -u postgres \
  /nix/store/izn6vb0x9c7w8705a7dsscmglcij1q4i-postgresql-16.10/bin/postgres \
  -D /var/lib/postgresql/16 \
  -p 55432 \
  -k /tmp
```
```
# Get row rounts for significant tables in postgresql 17
$ sudo -u postgres psql -d tandoor -c "SELECT count(*) FROM auth_user, cookbook_recipe;"
count ------- 0 (1 row)
```
```
# Get row rounts for significant tables in postgresql 16
$ sudo -u postgres \ /nix/store/izn6vb0x9c7w8705a7dsscmglcij1q4i-postgresql-16.10/bin/psql \
   -h /tmp -p 55432 -d tandoor \
   -c "SELECT count(*) FROM auth_user, cookbook_recipe;" 
count ------- 1478 (1 row)
```
```
# Compare tables in postgresql 16 and 17
$ diff <(sudo -u postgres /nix/store/izn6vb0x9c7w8705a7dsscmglcij1q4i-postgresql-16.10/bin/psql -h /tmp -p 55432 -d tandoor -c "\dt" | cat) <(sudo -u postgres psql -d tandoor -c "\dt" | cat)
12a13,14
>  public | cookbook_ailog                         | table | tandoor
>  public | cookbook_aiprovider                    | table | tandoor
81a84
>  public | mfa_authenticator                      | table | tandoor
91c94,95
< (87 rows)
---
>  public | usersessions_usersession               | table | tandoor
> (91 rows)
```
Did some research and learned that the additional tables don't matter as they will be created by django automatically. So I migrated the old database from version 16 to the new database.
```
# Dump both databases as backup
$ sudo -u postgres \
  /nix/store/izn6vb0x9c7w8705a7dsscmglcij1q4i-postgresql-16.10/bin/pg_dump \
    -h /tmp \
    -p 55432 \
    -Fc \
    -d tandoor \
    -f /tmp/tandoor_pg16.dump

$ sudo -u postgres pg_dump \
    -Fc \
    -d tandoor \
    -f /tmp/tandoor_pg17.dump
```
```
# Delete database in version 17 and recreate empty
$ sudo -u postgres psql <<'EOF'
DROP DATABASE tandoor;
CREATE DATABASE tandoor OWNER tandoor;
EOF
```
```
# Import old database into version 17
$ sudo -u postgres \
  pg_restore \
    -d tandoor \
    --clean \
    --if-exists \
    /tmp/tandoor_pg16.dump
```
```
# Change password hash
$ sudo -u postgres psql <<'EOF'
ALTER ROLE tandoor SET password_encryption = 'scram-sha-256';
\password tandoor
EOF
```
```
# Stop postgresql 16
$ sudo -u postgres /nix/store/izn6vb0x9c7w8705a7dsscmglcij1q4i-postgresql-16.10/bin/pg_ctl \
  -D /var/lib/postgresql/16 stop
```
```
# Restart Services
sudo systemctl restart postgresql tandoor-recipes
```
After that everything worked fine again. Hope it helps someone else.

@jvanbruegge @ryand56
Is it possible to refine the migration from 25.05 to 25.11 so the postgresql database is migrated to version 17 and the user password is rehashed with SCRAM (if needed).
