From: "axelsimon" <axelsimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: music-assistant: generated systemd unit leads to seccomp violation coredump
Date: Wed, 08 Apr 2026 13:32:50 +0000
Message-ID: <506696.c4206610774@nixpkgs.nixlore.dev>
In-Reply-To: <506696@nixpkgs.nixlore.dev>
References: <506696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506696#issuecomment-4206610774
X-GitHub-Login: axelsimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your answer @emilylange. I am pulling music-assistant from unstable, this was set up in the past when that was the only way to get a recent enough version to get certain features, however I must admit I didn't check if this was still necessary in a while (as my MA install had simply been broken).
This is done with a flake with:
```
…
outputs = {
  …
  let
  …
  pkgsUnstable = nixpkgs-unstable.legacyPackages.${system};

  in {
    nixosConfigurations = {
      (configs)
```
and then defining `package = pkgsUnstable.music-assistant`.

I don't know that downgrading to 2.6.3 is going to work so well, given there might be some internal MA database that might not like it, but I can try and see if it fixes the issue.
