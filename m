From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymitsubishi: 0.4.1 -> 0.4.2
Date: Tue, 02 Dec 2025 17:40:59 +0000
Message-ID: <462803.c3603240925@nixpkgs.nixlore.dev>
In-Reply-To: <462803@nixpkgs.nixlore.dev>
References: <462803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462803#issuecomment-3603240925
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also note that the source as cached by Hydra has
```
version = "0.4.1"
```
in `pyproject.toml`. I suggest you add
```nix
postPatch = ''
  grep -qF 'version = "${version}"'
'';
