From: "axelsimon" <axelsimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/borgmatic: Automatic use of `sudo` when Postgres `username` is set is overbearing
Date: Wed, 18 Mar 2026 15:50:07 +0000
Message-ID: <435548.c4083613553@nixpkgs.nixlore.dev>
In-Reply-To: <435548@nixpkgs.nixlore.dev>
References: <435548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435548#issuecomment-4083613553
X-GitHub-Login: axelsimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my experience, setting
```
	services.borgmatic = {
		databases = {
			postgresql_databases = {
				# Database to backup
				name = "immich";
				# Database user
				username = "immich";
			};
		};
		…
	}; 
```
is enough to make the module fail, as it will complain about the password not being set (despite the immich user existing as a unix user):

```
       … from call site
         at /nix/store/6506wv90034i61g33h3i7jn1bv2fqm8a-source/nixos/modules/services/backup/borgmatic.nix:126:5:
          125|   anycfgRequiresSudo =
          126|     requireSudo cfg.settings || lib.any requireSudo (lib.attrValues cfg.configurations);
             |     ^
          127| in

       … while calling 'requireSudo'
         at /nix/store/6506wv90034i61g33h3i7jn1bv2fqm8a-source/nixos/modules/services/backup/borgmatic.nix:14:5:
           13|   requireSudo =
           14|     s:
             |     ^
           15|     s ? postgresql_databases

       … while calling the 'any' builtin
         at /nix/store/6506wv90034i61g33h3i7jn1bv2fqm8a-source/nixos/modules/services/backup/borgmatic.nix:16:8:
           15|     s ? postgresql_databases
           16|     && lib.any (d: d ? username && !(d ? password) && !(d ? pg_dump_command)) s.postgresql_databases;
             |        ^
           17|   addRequiredBinaries =

       … while evaluating the second argument passed to builtins.any

       error: expected a list but found a set: { name = «thunk»; username = «thunk»; }
```
