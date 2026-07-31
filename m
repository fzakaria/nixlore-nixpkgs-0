From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: setup-hooks: take structural `cmakeEntries`
Date: Fri, 31 Jul 2026 20:26:25 +0000
Message-ID: <442017.rc3693173439@nixpkgs.nixlore.dev>
In-Reply-To: <442017.patch.2f1e987df5ba@nixpkgs.nixlore.dev>
References: <442017@nixpkgs.nixlore.dev> <442017.patch.2f1e987df5ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442017#discussion_r3693173439
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/cmake.section.md b/doc/hooks/cmake.section.md

> The pitfall I could think of is how to determine if a variable can be changed during build. (If one reference from $NIX_ATTRS_JSON_FILE or $NIX_ATTRS_SH_FILE, they are essentially immutable during build.) Still, I lean toward establishing per-package <pkg>.overrideAttrs interface documentation instead of potential dark magic to change the attribute files.

Then we're back at square one, unable to access structured data from subprocesses and having to serialize and re-export as environment variables after the bash setup hooks have run
