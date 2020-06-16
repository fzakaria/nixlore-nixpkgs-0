From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Google Chrome complains that its SUID sandbox isn't configured correctly
Date: Tue, 16 Jun 2020 01:04:04 +0000
Message-ID: <89599.c644469029@nixpkgs.nixlore.dev>
In-Reply-To: <89599@nixpkgs.nixlore.dev>
References: <89599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89599#issuecomment-644469029
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos:

> Does e.g. `unshare --user --pid echo Success` also work?

I see that it does not:
```
$ unshare --user --pid echo Success
unshare: unshare failed: Operation not permitted
```

I had forgotten that I also [have a limit on the number of user namespaces](https://github.com/8573/nixos-config/blob/master/sections/boot/default.nix#L27-L30), but raising this limit even to a million doesn't change the result of `unshare --user --pid echo Success`.
