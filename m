From: "Raekellie" <Raekellie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyopenjtalk-plus: fix build with Cython 3.3.0
Date: Wed, 21 Oct 2026 22:31:22 +0000
Message-ID: <576063.c6327992682@nixpkgs.nixlore.dev>
In-Reply-To: <576063@nixpkgs.nixlore.dev>
References: <576063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576063#issuecomment-6327992682
X-GitHub-Login: Raekellie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bandaid fix for anyone coming across this and just wanting to get it to build:
`nixpkgs.overlays = [
        (final: super: {
                pyopenjtalk-plus =
                    super.pyopenjtalk-plus.overrideAttrs (previousAttrs: {
                            doCheck = false;
                    });
        })
];`
