From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadlock-mod-manager: init at 0.10.1
Date: Wed, 29 Oct 2025 13:43:26 +0000
Message-ID: <456702.c3461599624@nixpkgs.nixlore.dev>
In-Reply-To: <456702@nixpkgs.nixlore.dev>
References: <456702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456702#issuecomment-3461599624
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, after `strace`-ing, I realised the issue. It's trying to create some file `~/.local/share/applications/.deadlock-modmanager-wrapped-handler.desktop` which I've prevented programs from being able to do (because said desktop files will _always_ be broken).

I don't know what's creating it, but it looks to be related to tauri itself somehow.
