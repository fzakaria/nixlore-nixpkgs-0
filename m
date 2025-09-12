From: "Cal-Nine" <Cal-Nine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature Request: auto-rollback on auto-upgrade failure
Date: Fri, 12 Sep 2025 10:54:20 +0000
Message-ID: <431374.c3284799465@nixpkgs.nixlore.dev>
In-Reply-To: <431374@nixpkgs.nixlore.dev>
References: <431374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431374#issuecomment-3284799465
X-GitHub-Login: Cal-Nine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just wanted to amend my example script; the `cp` command on line 2 should have no clobber `-n` flag.

I found that only backing up the flake.lock if there is no existing backup better ensures there is a flake.lock that will build. If something happens to prevent the service from rolling back, you don't want the next run of the service to override that backup with a flake.lock has never been used by a successful build. This way, the next time the script runs, it will either succeed and delete the backup, or will fail and will fall back to a flake.lock that is more likely to work.

I also changed line 4 to account for failed rollback to make sure backup isn't erroneously deleted, although I don't know what would ever cause that.

```
set +e
cp -n /etc/nixos/flake.lock /etc/nixos/flake.lock.bak &&
nix flake update --flake /etc/nixos &&
(${config.system.build.nixos-rebuild}/bin/nixos-rebuild boot || (mv /etc/nixos/flake.lock.bak /etc/nixos/flake.lock && echo "Upgrade failed, rolled back") &&
rm /etc/nixos/flake.lock.bak
```

I might as well add, in my config the script also moves the backup to a directory called "rollbacks" instead of deleting it at the end, renamed to the hash of the nixpkgs input inside (using this as the filename means only one version of each nixpkgs version is kept so that rolling back will rollback nixpkgs, ignoring updates of other inputs but keeping them in sync with nixpkgs). I have a rollback alias to use the most recent file from the rollbacks directory as the flake.lock, and an update-cancel alias which uses the flake.lock.bak file to manually cancel a failed update that for whatever reason didn't roll back (I probably cancelled it). Here's my actual script (it's a little different to the original example, also has built in garbage collect):

```
set +e
cp -n /etc/nixos/flake.lock /etc/nixos/flake.lock.bak &&
nix flake update --flake /etc/nixos &&
${config.system.build.nixos-rebuild}/bin/nixos-rebuild boot && success=1
if [[ "$success" = "1" ]]; then
  mkdir -p /etc/nixos/rollback &&
  mv /etc/nixos/flake.lock.bak /etc/nixos/rollback/$(jq '.nodes.nixpkgs.locked.narHash' /etc/nixos/flake.lock.bak | sed 's/sha256-\|\/\|\"\|=//g').flake.lock &&
  echo "Commencing Garbage Collection"
  (exec ${config.nix.package.out}/bin/nix-collect-garbage --quiet --delete-older-than ${config.nix.gc.delete-older-than} || echo "Garbage Collection Failed")
  ${config.system.build.nixos-rebuild}/bin/nixos-rebuild boot
else
  echo "Update Failed, Cancelling Update (await confirmation on successful cancel)" &&
  mv /etc/nixos/flake.lock.bak /etc/nixos/flake.lock && echo "Update successfully cancelled" || echo "Error: Attempted to cancel update but no flake.lock.bak file was found"
fi
```
(I added the `nix.gc.delete-older-than` option, just didn't want to fill up my comment with the whole nix module)

Aliases:
```
environment.shellAliases = {
  update-cancel = ''sudo sh -c 'systemctl stop nixos-upgrade; mv /etc/nixos/flake.lock.bak /etc/nixos/flake.lock && echo "Update successfully cancelled" || echo "Error: Attempted to cancel update but no flake.lock.bak file was found' '';
  update-cancel-clear = "sudo rm /etc/nixos/flake.lock.bak";
  rollback = ''sudo sh -c 'if [[ "$(ls /etc/nixos/rollback/)" = "" ]]; then
                 echo "Nothing in Rollback History"
               else
                 mv -fv /etc/nixos/rollback/$(ls -t /etc/nixos/rollback | head -n 1) /etc/nixos/flake.lock
               fi' '';
};
```

Gives me a simple, reliable, hands off update and rollback system.
