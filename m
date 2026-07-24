From: "AlexLov" <AlexLov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/resolved:_dnsDelegates_fails_with_=E2=80=9Cattribute_?= =?utf-8?q?'Resolve'_missing=E2=80=9D?=
Date: Fri, 24 Jul 2026 16:14:39 +0000
Message-ID: <545142.c5071921696@nixpkgs.nixlore.dev>
In-Reply-To: <545142@nixpkgs.nixlore.dev>
References: <545142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545142#issuecomment-5071921696
X-GitHub-Login: AlexLov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the issue is in this part https://github.com/NixOS/nixpkgs/blob/ccf57f6b6e4609dd1b59bbc70ed17dcce3b9d56c/nixos/modules/system/boot/resolved.nix#L216-L221

`dnsDelegates` is not part of `services.resolved.settings`, and it does not have `Resolve` option, only `Delegate` option, but `transformSettings` expects to have `Resolve` key in its value.
