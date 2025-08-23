From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencascade-occt: add optional vtk dependency
Date: Sat, 23 Aug 2025 23:42:27 +0000
Message-ID: <433252.c3217480818@nixpkgs.nixlore.dev>
In-Reply-To: <433252@nixpkgs.nixlore.dev>
References: <433252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433252#issuecomment-3217480818
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have opened a pull request to upstream https://github.com/Open-Cascade-SAS/OCCT/pull/683.
Not sure if the patch will be accepted by upstream. Also, the patch based on occt master branch can not apply to occt-7.8.1.

As https://github.com/NixOS/nixpkgs/pull/433247 do need this pull request, maybe we can simply mark `isDarwin &&  withVtk` a bad platform by adding these two lines in meta attrs
```
# VTK lacks X support on the Darwin platform
broken = stdenv.hostPlatform.isDarwin &&  withVtk;
```
And we will fix the Darwin build withVtk in the next opencascade-occt: 7.8.1 -> 7.9.1 upgrade.

I am not the commiter nor the package maintainer, these are personly suggestions.
