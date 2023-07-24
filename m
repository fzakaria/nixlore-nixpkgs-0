From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: rebuild less derivations on nixpkgs/config hash changes.
Date: Mon, 24 Jul 2023 09:58:59 +0000
Message-ID: <238557.c1647597260@nixpkgs.nixlore.dev>
In-Reply-To: <238557@nixpkgs.nixlore.dev>
References: <238557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238557#issuecomment-1647597260
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Ok, so maybe a different approach that would also avoid rebuilding things that depend on the system path is to have one `json` file per revision instead of a global one. That file will still have to rebuilt, but only that.
> 
> But the issue is that you need to find it, so then we'd be back at having a changing reference to the JSON file in the `nixos-version` script, and we'd be rebuilding the system path and all its dependents on every version bump again, right?
> 
> The idea here is to make it possible for `nixos-version` to find the JSON file without needing to rebuild the script itself, but that means that we are less fine-grained. Unless we can do something with `$0` instead, as suggested above.

Yes, I was thinking of using  `$0` to find the associated `json` file
