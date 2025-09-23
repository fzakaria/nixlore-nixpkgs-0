From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espanso: 2.2-unstable-2024-05-14 -> 2.3
Date: Tue, 23 Sep 2025 18:12:06 +0000
Message-ID: <443247.c3325057847@nixpkgs.nixlore.dev>
In-Reply-To: <443247@nixpkgs.nixlore.dev>
References: <443247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443247#issuecomment-3325057847
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi -- thanks for all your work on this, sorry it's taken me a little while to look at it.

This builds but does not seem to work on aarch64-darwin.

I think the problem is permissions related[^1] because you're no longer building the application bundle at all (which we should fix before merging):

```console
$ nix build github:nixos/nixpkgs#espanso
$ ls result
Applications  bin
$ nix build github:delafthi/nixpkgs/push-nmuvylmxoxzq#espanso
$ ls result
bin
```

[^1]: Specifically it tells me it needs permissions, but when the permissions screen pops up it doesn't include `espanso` to allow me to turn on the permissions -- usually this is because it needs an `Info.plist` with the appropriate app bundle, and this logic was removed in your PR
