From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: brave, brave-origin: CI does not request maintainers as reviewers by default
Date: Thu, 19 Nov 2026 23:06:42 +0000
Message-ID: <590481.c7024738145@nixpkgs.nixlore.dev>
In-Reply-To: <590481@nixpkgs.nixlore.dev>
References: <590481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590481#issuecomment-7024738145
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `brave` was moved out of /by-name/ when `brave-origin` was added because the two share files, and different folders under /by-name/ are not allowed to reference each-others files.

Depending on what _actually_ needs to be shared (functions, data, etc), you may be able to use passthru attrs on the primary package, rather than directly referencing a common file by its path.

That way you can still use by-name, still avoid external path refs, and still reuse common stuff.
