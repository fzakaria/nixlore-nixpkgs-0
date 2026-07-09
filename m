From: "brkzlr" <brkzlr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: 0.4.5 -> 0.10.2
Date: Thu, 09 Jul 2026 11:27:01 +0000
Message-ID: <535812.c4924568160@nixpkgs.nixlore.dev>
In-Reply-To: <535812@nixpkgs.nixlore.dev>
References: <535812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535812#issuecomment-4924568160
X-GitHub-Login: brkzlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Randomly found this through GitHub search and thought I'd chime in:
- PINCE is now at `0.9.2` instead of `0.9.1`
- We're not using libptrscan anymore since 0.6, there's no need to compile and bundle that one in.
- You should compile libmemscan with `ReleaseFast` instead of `ReleaseSafe` to match upstream.
- The script run wrapper needs some changes to match closely to what upstream is now doing since we bundle in the `DONTWRITEBYTECODE` env vars and such into the program now.
- I didn't check the entire script line by line, so I might've missed this, but I don't see you compiling the new mono_collector Zig sub-project and installing the required files. If you don't do that, PINCE will crash when you try using the Mono dissector and then users will come complaining to us why it's not working.
