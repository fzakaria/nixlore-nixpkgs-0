From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 8.21.0 -> 8.24.0
Date: Fri, 21 Aug 2026 03:58:26 +0000
Message-ID: <554794.c5365011684@nixpkgs.nixlore.dev>
In-Reply-To: <554794@nixpkgs.nixlore.dev>
References: <554794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554794#issuecomment-5365011684
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it is a common problem, it seems related to pnpm11, it does more stuff / is heavier, I have been building pnpmDeps separately or changing config/params to build locally. CI seems to build just fine, they have more power.

To build locally sometimes I do
```nix
prePnpmInstall = ''
  pnpm config set fetch-timeout 1800000
'';
```
