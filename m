From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lldap: use systemd's LoadCredential for secrets
Date: Fri, 02 Jan 2026 19:15:48 +0000
Message-ID: <474559.r3623745379@nixpkgs.nixlore.dev>
In-Reply-To: <474559@nixpkgs.nixlore.dev>
References: <474559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474559#pullrequestreview-3623745379
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

As I said in my comments to the [previous PR](https://github.com/NixOS/nixpkgs/pull/445260#discussion_r2607667475), I'd prefer documenting the settings keys instead of environment variable. The reason being, that: a) we have already documented other settings keys as needed, and I think continuing there makes more sense than introducing a second tier of settings and b) env variables in lldap are derived from settings keys, so I'd consider settings keys the primary source of truth.

As to the approach of predicating off of the `_file` suffix of settings keys: I'm very sceptical of automagics like that. I'd very much rather see the list of credentials, we support, enumerated. I'm not really buying the argument that "[it increases complexity for those wanting to add credentials](https://github.com/NixOS/nixpkgs/pull/445260#discussion_r2387731216)": a) credentials support is central to the security properties of lldap, so any verboseness there is likely well invested and b) if you want to derive the assertions for settings and env vars, you can very easily do that from `services.lldap.credentials.*` keys as well. **EDIT** also c) the set of service credentials is unlikely to grow, and if it does that would likely be in context of substantial new features, which will likely require some rework to the module anyway.
