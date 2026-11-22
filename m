From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-stack: don't override entire fixupPhase
Date: Sun, 22 Nov 2026 22:01:42 +0000
Message-ID: <591867.c7086494476@nixpkgs.nixlore.dev>
In-Reply-To: <591867@nixpkgs.nixlore.dev>
References: <591867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591867#issuecomment-7086494476
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternative solution, which might be preferable: overriding the `installPhase` which [defaults to copying `$GOPATH/bin` to `$out/bin`](https://github.com/NixOS/nixpkgs/blob/93a9ed0a866099a230ed5146a5bb7d16fd5c9b14/pkgs/build-support/go/module.nix#L385-L394):

```nix
installPhase = ''
  runHook preInstall

  mkdir -p "$out"/bin
  cp "$GOPATH"/bin/gh-stack "$out"/bin

  runHook postInstall
'';
```
