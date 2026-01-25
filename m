From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: deb-compile (`(import pkgs/build-support/vm/test.nix).buildInDebian`)
Date: Sun, 25 Jan 2026 12:53:41 +0000
Message-ID: <469998.c3796620912@nixpkgs.nixlore.dev>
In-Reply-To: <469998@nixpkgs.nixlore.dev>
References: <469998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469998#issuecomment-3796620912
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey @Jayman2000 ,

i can confirm this did not work back then:

`ubuntu1804i386` was not defined in the main file:
https://github.com/NixOS/nixpkgs/blob/cd3325f49144f731e5ae3c13ac7f2cfb62dcd1f4/pkgs/build-support/vm/default.nix#L992-L1051

the commit you are using references a very old ubuntu version: https://github.com/NixOS/nixpkgs/blob/cd3325f49144f731e5ae3c13ac7f2cfb62dcd1f4/pkgs/build-support/vm/test.nix#L44

the definition of the 1804 was removed in #409108 , but the tests was missed out.

in this MR #471901 it was shown, that it works. so please use the commit cf33c290c28c375d9539d0afd4d7ba09a444e7a1 or the latest on master (i suggest this)
