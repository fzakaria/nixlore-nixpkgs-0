From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] scikit-build-core: Add setup hook to handle cmake flags
Date: Thu, 25 Sep 2025 01:50:19 +0000
Message-ID: <431701.c3331392514@nixpkgs.nixlore.dev>
In-Reply-To: <431701@nixpkgs.nixlore.dev>
References: <431701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431701#issuecomment-3331392514
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SKBUILD_CMAKE_ARGS should be strings seperated with ";", But some how it turns out to be string seperated with space.

As a result, python3Packages.islpy failed with this pr. One can check this by adding 
```
  preBuild = ''
    echo $SKBUILD_CMAKE_ARGS
  '';
```
