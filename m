From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-minimal-bootstrap-sources: fix build
Date: Wed, 04 Feb 2026 15:32:51 +0000
Message-ID: <486942.c3848144791@nixpkgs.nixlore.dev>
In-Reply-To: <486942@nixpkgs.nixlore.dev>
References: <486942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486942#issuecomment-3848144791
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had second thoughts about the correctness of this patch. But after re-checking with a chain of

    nix build -f . make-minimal-bootstrap-sources -o stage0-posix-1.9.1-source
    nix-store --add-fixed --recursive ./stage0-posix-1.9.1-source
    nix hash path /nix/store/4f7nm8dblrdy74gmsl62b25rjrh4jcz3-stage0-posix-1.9.1-source

I could see that the hash really matched `pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/bootstrap-sources.nix`.
