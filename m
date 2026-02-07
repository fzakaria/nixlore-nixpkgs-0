From: "petertriho" <petertriho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llvm_22
Date: Sat, 07 Feb 2026 06:13:11 +0000
Message-ID: <487193.c3863695514@nixpkgs.nixlore.dev>
In-Reply-To: <487193@nixpkgs.nixlore.dev>
References: <487193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487193#issuecomment-3863695514
X-GitHub-Login: petertriho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @obreitwi I had the same issue with tmux-fingers causing darwin builds to fail. What worked for me was using nixpkgs overlay
https://github.com/petertriho/nix-config/commit/492b3dadd118939cf9de710f0aee3f4f4deeb877
```
nixpkgs = {
  overlays = [
    final: prev: {
  	crystal = prev.crystal_1_18;
	 };
  ];
}
```
