From: "adeci" <adeci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: add root directory ownership check
Date: Tue, 12 Aug 2025 23:09:52 +0000
Message-ID: <432399.c3181353565@nixpkgs.nixlore.dev>
In-Reply-To: <432399@nixpkgs.nixlore.dev>
References: <432399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432399#issuecomment-3181353565
X-GitHub-Login: adeci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not convinced that this change is desirable. It's not only about sandboxes in which we cannot build anymore. I think it's a sensible use-case to run nixos-install on a normal directory not owned by root.
> 
> I'm in favour of reverting.

Understood, I still believe the check is valuable for preventing failures when the installation target isn't owned by root:root, since the mount point's ownership reflects what will become the installed system's `/` ownership. #432261 demonstrated that when the installation target isn't owned by root:root, it can cause issues like:
- systemd unsafe path transition errors
- failed mounts which prevented units like graphical sessions from starting
- silent installation 'success' which can cause boot failures later and can be difficult to track down

I have an understanding that root-filesystem root-ownership is a fundamental Unix assumption made that systemd and init rely on. ["systemd tmpfiles refuses to make changes within such a dir, for security reasons"](https://github.com/systemd/systemd/issues/19618#issuecomment-843273818). I agree that this blocking is annoying in the cases where you may just know what you're doing and want to do this anyways, maybe a `--force-non-root-target` flag can be added to address this for users who understand the risk? The nixbld and standard sandbox installs used by hydra, aws ec2, etc are fixed with this [commit](https://github.com/adeci/nixpkgs/commit/62d946316ea7d753aa8dbe0bc446bbf0b0a092ac) I have held off from opening a pr on just yet.

Any feedback would be great, do you think it's valuable to keep this check in, exempt sandbox installs that use nixbld via a check for `$NIX_BUILD_TOP`, and create a flag for advanced usage to force the install on non-root directory (which can be shown in the error message after the check throws to make users aware it exists)?
