From: "AstroSnail" <AstroSnail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: editres: fails to fetch widget tree
Date: Thu, 20 Aug 2026 07:20:20 +0000
Message-ID: <554290.c5352708930@nixpkgs.nixlore.dev>
In-Reply-To: <554290@nixpkgs.nixlore.dev>
References: <554290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554290#issuecomment-5352708930
X-GitHub-Login: AstroSnail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I find it likely that the bug is the result of the following:
- libXmu updated to 1.3.0 and bumped the editres protocol version. https://gitlab.freedesktop.org/xorg/lib/libxmu/-/merge_requests/18
- editres updated to 1.1.0 to support the new protocol version. https://gitlab.freedesktop.org/xorg/app/editres/-/merge_requests/7
- nixpkgs updated libXmu to 1.3.0. #483624
- nixpkgs has not yet updated editres to 1.1.0 or a later version. PR is currently open #554302 (when I started this issue the PR was closed #513797)
