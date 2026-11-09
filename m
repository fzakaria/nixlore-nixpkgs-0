From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: pass `--no-check-sigs` when copying over `ssh-ng`
Date: Mon, 09 Nov 2026 14:21:54 +0000
Message-ID: <574160.c6742384876@nixpkgs.nixlore.dev>
In-Reply-To: <574160@nixpkgs.nixlore.dev>
References: <574160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574160#issuecomment-6742384876
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not too sure why this check happens, but I imagine if you setup your system correctly `nix copy` will work since you should have the signature trusted. Adding `--no-check-sigs` blindly would reduce the security for those that want to have the signature check.

Here's the full cmd I used, user is in host's trusted user:
```
nixos-rebuild boot --flake .#xxx --target-host user@host --sudo --ask-sudo-password (normal one, working as expected)

nixos-rebuild boot --flake .#xxx --target-host ssh-ng://user@host --sudo --ask-sudo-password (error: cannot add path '....' because it lacks a signature by a trusted key)
```

From what I observed in the failing case, the copy finished, and later during activation, it suddenly report the error since ssh-ng uses nix copy, which checks signatures by default, which caused the issue. That's what I understand by far.
