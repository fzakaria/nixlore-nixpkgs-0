From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Sat, 10 Oct 2026 03:39:20 +0000
Message-ID: <543078.c6093387109@nixpkgs.nixlore.dev>
In-Reply-To: <543078@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#issuecomment-6093387109
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did address the last few comments. No drastic changes in the branch, but I added some comments, renamed some variables, and such.

Of note, I took the liberty and included a fix `pkgs` -> `hostPkgs` in the new nspawn-interactive.nix test where it calls **host** tools like `xdotool` to interact with the viewer.

(This also made me realize that I have a gap in [nspawn-for-darwin](https://github.com/NixOS/nixpkgs/pull/563416) implementation where I don't properly substitute `hostPkgs` as the nested environments are spawned. I am not sure I know the answer on how this should be done technically, but we definitely don't want darwin `hostPkgs` suddenly leak into the nested nspawn test as its `hostPkgs`.)

---

**Since the changes are relatively minor, I feel ok to merge it myself. I will give myself and others time to chime in with the last thoughts - this weekend. If I don't hear from anyone, I will merge it on Monday.**
