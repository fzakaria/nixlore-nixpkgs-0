From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-desktop: init at 4.4212.0
Date: Mon, 12 Oct 2026 15:41:04 +0000
Message-ID: <537215.c6127566533@nixpkgs.nixlore.dev>
In-Reply-To: <537215@nixpkgs.nixlore.dev>
References: <537215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537215#issuecomment-6127566533
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heads-up: 79a0b28 dropped `libseccomp` and `libcap_ng`, but the .deb still ships `resources/virtiofsd`, which links against both, so `autoPatchelfHook` fails:

    auto-patchelf could not satisfy dependency libseccomp.so.2 wanted by .../resources/virtiofsd
    auto-patchelf could not satisfy dependency libcap-ng.so.0 wanted by .../resources/virtiofsd

Adding them back to the args and `buildInputs` fixes it. With that, 2.31226.1 also builds and runs fine with just the version/hash bump (x86_64).

Found and drafted with help from Claude Code (Opus 5.5).
