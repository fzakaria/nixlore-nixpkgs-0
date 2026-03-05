From: "concatime" <concatime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ship correct NFS modules when mounting from initrd
Date: Thu, 05 Mar 2026 13:13:07 +0000
Message-ID: <492102.c4004974094@nixpkgs.nixlore.dev>
In-Reply-To: <492102@nixpkgs.nixlore.dev>
References: <492102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492102#issuecomment-4004974094
X-GitHub-Login: concatime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. Yes, one can use nfs4 as a filesystem type to indicate that I want to mount nfs4,
> but I can also use nfsvers=4 as a mount option, which is the recommended way.
> In the latter case, this method would quietly fail.

Hmm, I designed the condition so that if `nfs` is specified, both NFS v3 and v4 are shipped. Why would it quietly fail? Is it in the case of using v2?
```nix
lib.optional nfsInInitrd "nfsv3" ++ lib.optional (nfsInInitrd || nfs4InInitrd) "nfsv4";
```
I could also parse the `fileSystems.<name>.options` and look for `nfsvers=` or `vers=`. WDYT?

> 2. There should also be a test that covers the specific case of mounting nfs in the initrd
phase.

I'm not familiar enough with the testing infrastructure. I'll try to look into it.
