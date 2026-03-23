From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cosmic-settings-daemon: can't build due to duplicate git source
Date: Mon, 23 Mar 2026 20:08:30 +0000
Message-ID: <501981.c4113381344@nixpkgs.nixlore.dev>
In-Reply-To: <501981@nixpkgs.nixlore.dev>
References: <501981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501981#issuecomment-4113381344
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think this is due to multiple dependencies having source = "git+https://github.com/pop-os/dbus-settings-bindings#" at different commit hashes. This builds fine if they all have the same commit. It seems like this is something that cargoBuildHook should support.
> 
> I hit the same thing at one point when trying to package a different program. I don't think this is something `cargoBuildHook` should support, as cargo itself will complain about it when trying to build.

Yeah the fix de-dupes it:
https://github.com/NixOS/nixpkgs/pull/501979#issuecomment-4103857983
