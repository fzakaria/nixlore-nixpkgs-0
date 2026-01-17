From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openturns
Date: Sat, 17 Jan 2026 01:01:16 +0000
Message-ID: <480860.c3762423960@nixpkgs.nixlore.dev>
In-Reply-To: <480860@nixpkgs.nixlore.dev>
References: <480860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480860#issuecomment-3762423960
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we can use something like
```
postInstall = ''
substituteInPlace "$out"/lib/cmake/pagmo/pagmo_export.cmake \
      --replace 'INTERFACE_INCLUDE_DIRECTORIES "''${_IMPORT_PREFIX}/include"' 'INTERFACE_INCLUDE_DIRECTORIES "'$dev'"'
'';
```
or just don't split the outputs.
