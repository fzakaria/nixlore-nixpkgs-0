From: "ChrisOboe" <ChrisOboe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: slimserver: doesn't start
Date: Mon, 05 Jan 2026 16:47:00 +0000
Message-ID: <477209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477209
X-GitHub-Login: ChrisOboe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

on nixos-unstable slimserver doesn't start anymore. it crashes with the following message: 

Carp::Clan::__ANON__ (221) Warning: Carp::Clan::__ANON__(): DBI Exception: DBD::SQLite::db prepare_cached failed: no such function: ARRAY [for Statement "SELECT me.id, me.name, me.namesort, me.musicmagic_mixable, me.namesearch, me.musicbrainz_id, me.extid FROM contributors me WHERE ARRAY(0x55c36194a7c8) = ?"] at /nix/store/p2r320zhb4hwr7p204v78fjdyvn35cwi-perl5.42.0-slimserver-9.0.3/Slim/Schema/Storage.pm line 126

### Steps to reproduce

try to start the slimserver service via services.slimserver.enable = true
the service won't start.

### Expected behaviour

that the server starts

### Screenshots

_No response_

### Relevant log output

```console
Jan 05 17:41:24 chump slimserver[2609746]: [26-01-05 17:41:24.4310] Slim::Schema::Storage::throw_exception (122) Backtrace:
Jan 05 17:41:24 chump slimserver[2609746]:    frame 0: Slim::Utils::Log::logBacktrace (/nix/store/p2r320zhb4hwr7p204v78fjdyvn35cwi-perl5.42.0-slimserver-9.0.3/Slim/Schema/Storage.pm line 122)
Jan 05 17:41:24 chump slimserver[2609746]:    frame 1: Slim::Schema::Storage::throw_exception (/nix/store/p2r320zhb4hwr7p204v78fjdyvn35cwi-perl5.42.0-slimserver-9.0.3/CPAN/DBIx/Class/Storage/DBI.pm line 598)
Jan 05 17:41:24 chump slimserver[2609746]:    frame 2: DBIx::Class::Storage::DBI::dbh_do (/nix/store/p2r320zhb4hwr7p204v78fjdyvn35cwi-perl5.42.0-slimserver-9.0.3/CPAN/DBIx/Class/Storage/DBI/Cursor.pm line 105)
Jan 05 17:41:24 chump slimserver[2609746]:    frame 3: DBIx::Class::Storage::DBI::Cursor::next (/nix/store/p2r320zhb4hwr7p204v78fjdyvn35cwi-perl5.42.0-slimserver-9.0.3/lib/DBIx/Class/ResultSet.pm line 954)
Jan 05 17:41:24 chump slimserver[2609746]:    frame 4: DBIx::Class::ResultSet::next (/nix/store/p2r320zhb4hwr7p204v78fjdyvn35cwi-perl5.42.0-slimserver-9.0.3/lib/DBIx/Class/ResultSet.pm line 1483)
Jan 05 17:41:24 chump slimserver[2609746]:    frame 5: DBIx::Class::ResultSet::first (/nix/store/p2r320zhb4hwr7p204v78fjdyvn35cwi-perl5.42.0-slimserver-9.0.3/Slim/Schema.pm line 574)
Jan 05 17:41:24 chump slimserver[2609746]:    frame 6: Slim::Schema::first (/nix/store/p2r320zhb4hwr7p204v78fjdyvn35cwi-perl5.42.0-slimserver-9.0.3/Slim/Schema.pm line 2055)
Jan 05 17:41:24 chump slimserver[2609746]:    frame 7: Slim::Schema::variousArtistsObject (/nix/store/p2r320zhb4hwr7p204v78fjdyvn35cwi-perl5.42.0-slimserver-9.0.3/Slim/Schema.pm line 218)
Jan 05 17:41:24 chump slimserver[2609746]:    frame 8: Slim::Schema::init (/nix/store/p2r320zhb4hwr7p204v78fjdyvn35cwi-perl5.42.0-slimserver-9.0.3/.slimserver.pl-wrapped line 548)
Jan 05 17:41:24 chump slimserver[2609746]:    frame 9: main::init (/nix/store/p2r320zhb4hwr7p204v78fjdyvn35cwi-perl5.42.0-slimserver-9.0.3/.slimserver.pl-wrapped line 671)
Jan 05 17:41:24 chump slimserver[2609746]:    frame 10: main::main (/nix/store/p2r320zhb4hwr7p204v78fjdyvn35cwi-perl5.42.0-slimserver-9.0.3/.slimserver.pl-wrapped line 1213)
Jan 05 17:41:24 chump slimserver[2609746]: [26-01-05 17:41:24.4310] Carp::Clan::__ANON__ (221) Warning: Carp::Clan::__ANON__(): DBI Exception: DBD::SQLite::db prepare_cached failed: no such function: ARRAY [for Statement "SELECT me.id, me.name, me.namesort, me.musicmagic_mixable, me.namesearch, me.musicbrainz_id, me.extid FROM contributors me WHERE ARRAY(0x55c36194a7c8) = ?"] at /nix/store/p2r320zhb4hwr7p204v78fjdyvn35cwi-perl5.42.0-slimserver-9.0.3/Slim/Schema/Storage.pm line 126
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7, NixOS, 26.05 (Yarara), 26.05.20260102.fb7944c`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Determinate Nix 3.15.1) 2.33.0`
 - nixpkgs: `/nix/store/ri19g370fjy8qwsfvg0fh7p6ziqmda4l-source`

### Notify maintainers

@adamcstephens @jecaro 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/477209
