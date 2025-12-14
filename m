From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hardware.opentabletdriver: Stuck on "Connecting to OpenTabletDriver Daemon" after upgrade to 25.11
Date: Sun, 14 Dec 2025 00:48:01 +0000
Message-ID: <469340.c3649997180@nixpkgs.nixlore.dev>
In-Reply-To: <469340@nixpkgs.nixlore.dev>
References: <469340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469340#issuecomment-3649997180
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I can also reproduce it (I see you recently updated the repro to use 25.11, I thought it was already on that and didn't check).

I'm confused why is it also running as a system level service, I'm bisecting which change caused it between 25.05 and 25.11.
A good commit is 6ee6f605fc54cf61ce0671d0fec9c10ce4656685, bad is c92e61274db29937375eb5b8309779f97d4f39f1. There's no changes to `opentabletdriver` in between.
