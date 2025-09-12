From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/lldap: File permissions problem for the new required `ldap_user_pass_file` option
Date: Fri, 12 Sep 2025 19:33:01 +0000
Message-ID: <438857.c3286586522@nixpkgs.nixlore.dev>
In-Reply-To: <438857@nixpkgs.nixlore.dev>
References: <438857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438857#issuecomment-3286586522
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to read the source code, those variables are not greppable. There's a bit of documentation [here](https://github.com/lldap/lldap/blob/c68f9e7cabcaaa894b1a405d7bb4da1e0273fae6/docs/install.md?plain=1#L30-L33):

> Secrets can also be set through a file. The filename should be specified by the variables `LLDAP_JWT_SECRET_FILE` or `LLDAP_KEY_SEED_FILE`, and the file contents are loaded into the respective configuration parameters. Note that `_FILE` variables take precedence.

[This code](https://github.com/lldap/lldap/blob/c68f9e7cabcaaa894b1a405d7bb4da1e0273fae6/server/src/configuration.rs#L530-L534) shows how it forms a `LLDAP_KEY_SEED` env var from the configuration setting `key_seed`. So I guessed the same could be applied in the config file using `key_seed_file`. And [this code](https://github.com/lldap/lldap/blob/c68f9e7cabcaaa894b1a405d7bb4da1e0273fae6/server/src/configuration.rs#L569-L570) shows it filters those env vars only beginning with `LLDAP_`. I just can't find the code which reads from an env var or a file in the server. In the bootstrap it happens [here](https://github.com/lldap/lldap/blob/c68f9e7cabcaaa894b1a405d7bb4da1e0273fae6/scripts/bootstrap.sh#L61-L78).
