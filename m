From: "okwilkins" <okwilkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prime-agent: init at 0.9.8
Date: Sun, 09 Aug 2026 19:12:18 +0000
Message-ID: <550774.c5233383012@nixpkgs.nixlore.dev>
In-Reply-To: <550774@nixpkgs.nixlore.dev>
References: <550774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550774#issuecomment-5233383012
X-GitHub-Login: okwilkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maxbrunet https://github.com/NixOS/nixpkgs/pull/550244#pullrequestreview-4889151916

Thanks for your review and help here! I don't have access to macOS so your input is extremely useful.
I've implemented building the zeromq addon from source, but instead of the `ls | tail -1` path lookup (which picks the lowest ABI dir and depends on the shipped layout), I strip the run_vcpkg call and let zeromq's own cmake-ts build stage the addon and write the manifest itself, fully offline against nixpkgs' libzmq.

The broken prebuilts are removed and npm rebuild ignores scripts. Builds green on x86_64-linux. Darwin paths are in place (same flags as your patch) but need a native Darwin build to confirm.
