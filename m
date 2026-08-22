From: "Lunitur" <Lunitur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moonshine: init
Date: Sat, 22 Aug 2026 02:05:30 +0000
Message-ID: <544393.c5377268416@nixpkgs.nixlore.dev>
In-Reply-To: <544393@nixpkgs.nixlore.dev>
References: <544393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544393#issuecomment-5377268416
X-GitHub-Login: Lunitur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I checked the logs of moonshine service, got only one instance of error right after update. No errors since. Manually restarting the service also does not give errors. It is probably false error since it's not deterministic.
> 
> A non-deterministic error would still be an error...
> 
> Not sure why you're not also seeing this on restarts, since the PR doesn't do anything yet to make sleep inhibition work so I would expect it to fail consistently (which it does here).

I figured the issue, when switching generations NixOS failed to update bootloader, which caused the error to go away after reboot in my case. Adding supplementary group fixed the problem.
