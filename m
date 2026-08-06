From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimal-bootstrap: drop gcc runtime refs
Date: Thu, 06 Aug 2026 05:18:17 +0000
Message-ID: <549643.c5200677723@nixpkgs.nixlore.dev>
In-Reply-To: <549643@nixpkgs.nixlore.dev>
References: <549643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549643#issuecomment-5200677723
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch, it looks like when I split up my PR, it wasn't completely clean and introduced the size regression.

For context and as a heads-up, I'm working on cross-compilation within minimal-bootstrap. This would allow more systems to be bootstrappable and provide a complete alternative to bootstrap-seeds. This could entail having glibc-only target systems, where static linking would be undesirable.

I am hoping to submit #532618 and #494106 which would essentially have to revert this diff, while also keeping the total closure size at bay. This is because libgcc would be split out from the gcc output and become a far smaller runtime dependency. These PRs are currently pending review on #532616 but otherwise functional.
