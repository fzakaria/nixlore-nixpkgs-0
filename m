From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microdnf: fix build with cmake4
Date: Sat, 08 Nov 2025 01:52:02 +0000
Message-ID: <454581.c3505583339@nixpkgs.nixlore.dev>
In-Reply-To: <454581@nixpkgs.nixlore.dev>
References: <454581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454581#issuecomment-3505583339
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds, and probably works as good as it ever did. Though we'll have to wait a bit more to finally get a proper package manager on Nix :)

Some plugin loading issues.
```
$ sudo ./result/bin/microdnf update

(process:3342790): libpeas-WARNING **: 20:51:01.859: Failed to get 'dnf_command_upgrade_register_types' for module 'command_upgrade': 'dnf_command_upgrade_register_types':./result/bin/microdnf: undefined symbol: dnf_command_upgrade_register_types

(process:3342790): libpeas-WARNING **: 20:51:01.860: Error loading plugin 'command_upgrade'

(process:3342790): libpeas-WARNING **: 20:51:01.860: Failed to get 'dnf_command_swap_register_types' for module 'command_swap': 'dnf_command_swap_register_types': ./result/bin/microdnf: undefined symbol: dnf_command_swap_register_types

(process:3342790): libpeas-WARNING **: 20:51:01.860: Error loading plugin 'command_swap'

(process:3342790): libpeas-WARNING **: 20:51:01.860: Failed to get 'dnf_command_repoquery_register_types' for module 'command_repoquery': 'dnf_command_repoquery_register_types': ./result/bin/microdnf: undefined symbol: dnf_command_repoquery_register_types

(process:3342790): libpeas-WARNING **: 20:51:01.860: Error loading plugin 'command_repoquery'

(process:3342790): libpeas-WARNING **: 20:51:01.860: Failed to get 'dnf_command_repolist_register_types' for module 'command_repolist': 'dnf_command_repolist_register_types': ./result/bin/microdnf: undefined symbol: dnf_command_repolist_register_types

(process:3342790): libpeas-WARNING **: 20:51:01.860: Error loading plugin 'command_repolist'

(process:3342790): libpeas-WARNING **: 20:51:01.860: Failed to get 'dnf_command_remove_register_types' for module 'command_remove': 'dnf_command_remove_register_types': ./result/bin/microdnf: undefined symbol: dnf_command_remove_register_types

(process:3342790): libpeas-WARNING **: 20:51:01.860: Error loading plugin 'command_remove'

(process:3342790): libpeas-WARNING **: 20:51:01.860: Failed to get 'dnf_command_reinstall_register_types' for module 'command_reinstall': 'dnf_command_reinstall_register_types': ./result/bin/microdnf: undefined symbol: dnf_command_reinstall_register_types

(process:3342790): libpeas-WARNING **: 20:51:01.860: Error loading plugin 'command_reinstall'

(process:3342790): libpeas-WARNING **: 20:51:01.860: Failed to get 'dnf_command_module_reset_register_types' for module 'command_module_reset': 'dnf_command_module_reset_register_types': ./result/bin/microdnf: undefined symbol: dnf_command_module_reset_register_types

(process:3342790): libpeas-WARNING **: 20:51:01.860: Error loading plugin 'command_module_reset'

(process:3342790): libpeas-WARNING **: 20:51:01.860: Failed to get 'dnf_command_module_enable_register_types' for module 'command_module_enable': 'dnf_command_module_enable_register_types': ./result/bin/microdnf: undefined symbol: dnf_command_module_enable_register_types

(process:3342790): libpeas-WARNING **: 20:51:01.860: Error loading plugin 'command_module_enable'

(process:3342790): libpeas-WARNING **: 20:51:01.860: Failed to get 'dnf_command_module_disable_register_types' for module 'command_module_disable': 'dnf_command_module_disable_register_types': ./result/bin/microdnf: undefined symbol: dnf_command_module_disable_register_types

(process:3342790): libpeas-WARNING **: 20:51:01.860: Error loading plugin 'command_module_disable'

(process:3342790): libpeas-WARNING **: 20:51:01.860: Failed to get 'dnf_command_makecache_register_types' for module 'command_makecache': 'dnf_command_makecache_register_types': ./result/bin/microdnf: undefined symbol: dnf_command_makecache_register_types

(process:3342790): libpeas-WARNING **: 20:51:01.860: Error loading plugin 'command_makecache'

(process:3342790): libpeas-WARNING **: 20:51:01.860: Failed to get 'dnf_command_leaves_register_types' for module 'command_leaves': 'dnf_command_leaves_register_types': ./result/bin/microdnf: undefined symbol: dnf_command_leaves_register_types

(process:3342790): libpeas-WARNING **: 20:51:01.860: Error loading plugin 'command_leaves'

(process:3342790): libpeas-WARNING **: 20:51:01.860: Failed to get 'dnf_command_install_register_types' for module 'command_install': 'dnf_command_install_register_types':./result/bin/microdnf: undefined symbol: dnf_command_install_register_types

(process:3342790): libpeas-WARNING **: 20:51:01.860: Error loading plugin 'command_install'

(process:3342790): libpeas-WARNING **: 20:51:01.860: Failed to get 'dnf_command_download_register_types' for module 'command_download': 'dnf_command_download_register_types': ./result/bin/microdnf: undefined symbol: dnf_command_download_register_types

(process:3342790): libpeas-WARNING **: 20:51:01.860: Error loading plugin 'command_download'

(process:3342790): libpeas-WARNING **: 20:51:01.860: Failed to get 'dnf_command_distrosync_register_types' for module 'command_distro-sync': 'dnf_command_distrosync_register_types': ./result/bin/microdnf: undefined symbol: dnf_command_distrosync_register_types

(process:3342790): libpeas-WARNING **: 20:51:01.860: Error loading plugin 'command_distro-sync'

(process:3342790): libpeas-WARNING **: 20:51:01.860: Failed to get 'dnf_command_clean_register_types' for module 'command_clean': 'dnf_command_clean_register_types': ./result/bin/microdnf: undefined symbol: dnf_command_clean_register_types

(process:3342790): libpeas-WARNING **: 20:51:01.860: Error loading plugin 'command_clean'
This is microdnf, which implements subset of `dnf'.
Usage:
  microdnf [OPTION…] COMMAND

Commands:

Help Options:
  -h, --help                    Show help options

Application Options:
  --assumeno                    Automatically answer no for all questions
  -y, --assumeyes               Automatically answer yes for all questions
  --best                        Try the best available package versions in transactions
  --config=<config file>        Configuration file location
  --disablerepo=ID              Disable repository by an id
  --disableplugin=name          Disable plugins by name
  --enablerepo=ID               Enable repository by an id
  --enableplugin=name           Enable plugins by name
  --nobest                      Do not limit the transaction to the best candidates
  --installroot=PATH            Set install root
  --nodocs                      Install packages without docs
  --noplugins                   Disable loading of plugins
  --refresh                     Set metadata as expired before running the command
  --releasever=RELEASEVER       Override the value of $releasever in config and repo files
  --setopt=<option>=<value>     Override a configuration option (install_weak_deps=0/1, allow_vendor_change=0/1, keepcache=0/1, module_platform_id=<name:stream>, cachedir=<path>, reposdir=<path1>,<path2>,..., tsflags=nodocs/test, varsdir=<path1>,<path2>,..., repo_id.option_name=<value>)

error: Unknown command: 'update'
```
I think it's broken. (It can't locate plugins that implement the `(micro)dnf` commands.) How about marking it as broken - in addition to fixing the build for cmake?

---

Actually, taking back the "probably works as good as it ever did". It did recognize plugins back when it was introduced in 2018.
```
$ git checkout 18.09-beta-107702-g638eefae70a0
Updating files: 100% (64151/64151), done.
Note: switching to '18.09-beta-107702-g638eefae70a0'.

You are in 'detached HEAD' state. You can look around, make experimental
changes and commit them, and you can discard any commits you make in this
state without impacting any branches by switching back to a branch.

If you want to create a new branch to retain commits you create, you may
do so (now or later) by using -c with the switch command. Example:

  git switch -c <new-branch-name>

Or undo this operation with:

  git switch -

Turn off this advice by setting config variable advice.detachedHead to false

HEAD is now at 638eefae70a0 microdnf: init at 3.6.0

$ nix build --file . -L microdnf
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring

$ sudo ./result/bin/microdnf update
[sudo] password for ihrachyshka:
Nothing to do.
```
