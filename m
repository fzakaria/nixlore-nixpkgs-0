From: "komar007" <komar007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protols: fix well-known types/imports support
Date: Thu, 27 Nov 2025 17:46:00 +0000
Message-ID: <465302.c3586912752@nixpkgs.nixlore.dev>
In-Reply-To: <465302@nixpkgs.nixlore.dev>
References: <465302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465302#issuecomment-3586912752
X-GitHub-Login: komar007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Well-known types/imports support in protols depends on *.proto files provided by protobuf, which are not shipped with protols. protols finds these files using pkg-config in runtime, but pkg-config was not a dependency of protols in nixpkgs.
> 
> But is the protobuf coming from the same Nixpkgs checkout always relevant? Is it possible that some users want to use protobuf from their project or host system?

I would assume that since a change in the *.proto files (not even a breaking change causing a wire-format incompatibility, but a simple field rename) will usually cause crashes in code generated from these files when multiple versions are pulled in as a result of descriptor mismatches (which will happen eventually, as these are used a lot in independent libs), these files should almost never change.

However, when they do change, I would assume that a user may want to override them with their own changed version (or some newer version shipped with their version of protobuf). According to the implementation, the *.proto file lookup priority is:
- `-i` arguments,
- init options (coming from LSP client, I believe),
- the workspace directory,
- discovered protobuf.

It would be best to substitute the discovered protobuf files, which would make the injected files the lowest priority as intended, but for that I would need to actually implement the most cumbersome version of this fix (which I will if I have to...).
The next best thing would be to append `${protobuf}/include` to the arguments instead of prepending...

I will first verify if the lookup order is in fact what I think it is.
