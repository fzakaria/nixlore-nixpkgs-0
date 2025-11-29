From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson-tm-t88vi: init at 3.0.0.0
Date: Sat, 29 Nov 2025 22:15:45 +0000
Message-ID: <446904.c3591984148@nixpkgs.nixlore.dev>
In-Reply-To: <446904@nixpkgs.nixlore.dev>
References: <446904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446904#issuecomment-3591984148
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changing the required cmake version to this seems to fix the issue for me:
```nix
postPatch = ''
  substituteInPlace ./ppd/*.ppd --replace-fail "rastertotmtr" "$out/lib/cups/filter/rastertotmtr"

  substituteInPlace CMakeLists.txt \
    --replace-fail "cmake_minimum_required(VERSION 2.8)" "cmake_minimum_required(VERSION 3.10)"
'';
```
