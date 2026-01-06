From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: failed to start transient service unit - invalid environment block
Date: Tue, 06 Jan 2026 15:33:03 +0000
Message-ID: <476801.c3715151059@nixpkgs.nixlore.dev>
In-Reply-To: <476801@nixpkgs.nixlore.dev>
References: <476801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476801#issuecomment-3715151059
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we shouldn't use `systemd-run` for this particular case to be honest. `systemd-run` is supposed to be used when we want to switch inside a NixOS system only, but your case is a corner case (during NixOS lustrate process).

I am not sure if I want in this case to:
- Add a flag to run activation without `systemd-run` (like we do for the fallback case)
- Detect if the target host system is running NixOS
