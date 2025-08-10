From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Where should DLLs be installed?
Date: Sun, 10 Aug 2025 04:15:48 +0000
Message-ID: <431820.c3172353008@nixpkgs.nixlore.dev>
In-Reply-To: <431820@nixpkgs.nixlore.dev>
References: <431820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431820#issuecomment-3172353008
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not much fighting upstream build systems. move to output scripts + symlinks mean most stuff won't even notice that things are moved. (This is in stark contrast to moving *without* symlinks.)

I understand all the upstream stuff has implemented to MinGW thing. But you need to also consider all the logic in Nixpkgs which has *not* been upgraded. Setup hooks etc. I mean. That is where we would have to do a lot of work, and that work would probably annoy a lot of people.

I view the symlinks as thus not only making windows work at all (since no rpath), but also doing both convensions at the same time, to basically keep everyone happy. Also, had symlinks on windows existed when MinGW came up with their convention, I suspect they would have done my one instead.
