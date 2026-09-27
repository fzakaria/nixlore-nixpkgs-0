From: "lennartmueh" <lennartmueh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gitolite: add declarative configuration support
Date: Sun, 27 Sep 2026 19:52:51 +0000
Message-ID: <522345.c5859285075@nixpkgs.nixlore.dev>
In-Reply-To: <522345@nixpkgs.nixlore.dev>
References: <522345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522345#issuecomment-5859285075
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been using this module since July and just ran into a problem.

On `$ git push` I got:

```zsh
remote: fatal: cannot exec 'hooks/update': No such file or directory
remote: error: hook declined to update refs/heads/master
To ssh://HOSTNAME-git/REPO
 ! [remote rejected] master -> master (hook declined)
error: failed to push some refs to 'ssh://HOSTNAME-git/REPO'
```

On `HOSTNAME-git` (the server running gitolite with this module) I took a look and found a symlink.

```zsh
$ ls -l repositories/REPO.git/hooks/update
lrwxrwxrwx 1 gitolite gitolite 47 Jul  4 15:38 repositories/REPOs.git/hooks/update -> /var/lib/gitolite/.gitolite/hooks/common/update
$ cat /var/lib/gitolite/.gitolite/hooks/common/update
#!/nix/store/k7kxg101ikkm0cyf8jcqhg948vy542af-perl-5.42.0/bin/perl

use strict;
use warnings;

use lib $ENV{GL_LIBDIR};
use Gitolite::Hooks::Update;

# gitolite update hook
# ----------------------------------------------------------------------

update();               # is not expected to return
exit 1;                 # so if it does, something is wrong
```

This is gitolite's [update hook ensuring perms](https://github.com/sitaramc/gitolite/blob/782b05fece05e10f21ce2ed0ba308a8e23f151c2/src/lib/Gitolite/Hooks/Update.pm). It's included in the `$ gitolite setup` command.

I guess the problem is somewhere in `services.gitolite.commonHooks`, but for now I'm too tired.
