From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/printing: `cups-pdf` fails with `systemd.enableStrictShellChecks`
Date: Tue, 22 Sep 2026 18:03:41 +0000
Message-ID: <565864.c5781464794@nixpkgs.nixlore.dev>
In-Reply-To: <565864@nixpkgs.nixlore.dev>
References: <565864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565864#issuecomment-5781464794
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, this isn't a problem with the `cups-pdf` test. Curly braces are legal in the `location` string. This is shell check checking the arguments to `lpadmin` and complaining about things that look like shell expressions.

And it already got fixed 18 months ago: https://github.com/NixOS/nixpkgs/pull/370909 . Unfortunatelly, [a refactoring](https://github.com/NixOS/nixpkgs/pull/558981) dropped the fix so we have to reapply it.  This is now prepared in https://github.com/NixOS/nixpkgs/pull/565959 .
