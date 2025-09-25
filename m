From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostty: limit the amount of build cores
Date: Thu, 25 Sep 2025 15:25:52 +0000
Message-ID: <446056.c3334718913@nixpkgs.nixlore.dev>
In-Reply-To: <446056@nixpkgs.nixlore.dev>
References: <446056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446056#issuecomment-3334718913
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is again because Zig's hook does not correctly (or even really try to...) [handle](https://github.com/NixOS/nixpkgs/blob/7e0bcb51b14269ba0963182c8666aa3cb645568e/pkgs/development/compilers/zig/setup-hook.sh#L14-L19) regular controls of build parallelism [like other hooks](https://github.com/NixOS/nixpkgs/blob/858310f86722b2dc0ed6b11819264e59046925ff/pkgs/by-name/ni/ninja/setup-hook.sh#L6-L15) 🫠

I'm actually working on a PR to add that in

> I'm honestly surprised that it even worked for other Zig-based software like TigerBeetle and Bun then... Maybe we were all just collectively really lucky that we never ran into any parallelism-based bugs yet

I've tried building Bun and oddly enough, I don't think I've seen this problem on my Ampere hardware which is Arm. Last time I touched Bun, I had 64 cores. I have 128 cores and I remember updating zig and running a nixpkgs-review on it to build everything and Ghostty passing. It's possible this is only a problem on x86. I'm running some builds right now to verify this.
