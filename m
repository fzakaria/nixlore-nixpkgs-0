From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cosmic: random moments where screen gets locked
Date: Fri, 15 Aug 2025 13:35:43 +0000
Message-ID: <430719.c3191517940@nixpkgs.nixlore.dev>
In-Reply-To: <430719@nixpkgs.nixlore.dev>
References: <430719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430719#issuecomment-3191517940
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some TTY switching and was not able to reproduce that error, so I think that's probably it. If for some reason it's failing to write framebuffers (that's what DRM is--direct rendering manager), that would explain a locked screen. I'd report this upstream, this is unlikely to be a NixOS bug. I'd say this smells like a GPU driver bug because we can't reproduce it except a permission denied followed by no such file or directory doesn't seem consistent with that. But would you mind also checking dmesg for anything GPU-related?
