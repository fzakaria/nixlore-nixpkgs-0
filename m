From: "jonstacks" <jonstacks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sprite: 0.0.1-rc48 -> 2026-10-20-hotfix.1
Date: Tue, 20 Oct 2026 16:59:08 +0000
Message-ID: <576253.c6296420522@nixpkgs.nixlore.dev>
In-Reply-To: <576253@nixpkgs.nixlore.dev>
References: <576253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576253#issuecomment-6296420522
X-GitHub-Login: jonstacks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drawbu, Thank you for taking a look. I see that too on their website. My assumption is it is outdated docs.

For some background: I had previously tried to disable the update check, but it wasn't working as expected. I logged a ticket with the team https://community.fly.io/t/sprite-cli-disable-upgrade-checks/28790 and they were kind enough to get it out in a recent release.

I started with an Ubuntu docker image, installed curl in it, and installed version `v0.0.1-rc48` of the sprite CLI. When running `sprite upgrade --check`, the new date based versioning comes up for me and running `sprite upgrade` updates it to `2026-10-20-hotfix.1`:
```
root@3c73c3ea549e:/# sprite --version
sprite version v0.0.1-rc48 (27f6818)
root@3c73c3ea549e:/# 
root@3c73c3ea549e:/# 
root@3c73c3ea549e:/# sprite upgrade --check
Checking for updates...
Migrating configuration from version 1 to 1...
Latest client version: 2026-10-20-hotfix.1
Current client version: v0.0.1-rc48
An update is available. Run 'sprite upgrade' to install it.
root@3c73c3ea549e:/# 
root@3c73c3ea549e:/# 
root@3c73c3ea549e:/# sprite upgrade --check --channel release
Checking for updates...
Migrating configuration from version 1 to 1...
Latest client version: 2026-10-20-hotfix.1
Current client version: v0.0.1-rc48
An update is available. Run 'sprite upgrade' to install it.
root@3c73c3ea549e:/# 
root@3c73c3ea549e:/# 
root@3c73c3ea549e:/# 
root@3c73c3ea549e:/# sprite upgrade --check --channel rc
Checking for updates...
Error: no such channel: rc
root@3c73c3ea549e:/# 
root@3c73c3ea549e:/# 
root@3c73c3ea549e:/# 
root@3c73c3ea549e:/# sprite upgrade --check --channel dev    
Checking for updates...
Migrating configuration from version 1 to 1...
Latest client version: dev-8600a24
Current client version: v0.0.1-rc48
An update is available. Run 'sprite upgrade' to install it.
root@3c73c3ea549e:/#       
root@3c73c3ea549e:/# 
root@3c73c3ea549e:/# sprite upgrade
Checking for updates...
Migrating configuration from version 1 to 1...
Latest client version: 2026-10-20-hotfix.1
Current client version: v0.0.1-rc48
Downloading 2026-10-20-hotfix.1...
Installing new version...
Migrating configuration from version 1 to 1...
Successfully upgraded to client version 2026-10-20-hotfix.1
root@3c73c3ea549e:/# 
root@3c73c3ea549e:/# 
root@3c73c3ea549e:/# sprite --version
sprite version 2026-10-20-hotfix.1 (a6f9113)
```
