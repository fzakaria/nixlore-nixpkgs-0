From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.findlib: drop compiler references from built closures
Date: Mon, 22 Jun 2026 12:03:59 +0000
Message-ID: <534051.c4768058038@nixpkgs.nixlore.dev>
In-Reply-To: <534051@nixpkgs.nixlore.dev>
References: <534051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534051#issuecomment-4768058038
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stepbrobd yesterday I started working on splitting the compiler from `stdlib`, and I got a working build.
```
$ nix path-info -Sh ./result
/nix/store/97z8hi6jiny21g3r9nqi57i6vmm7cccf-ocaml5.4.1-lwt-6.1.2	  43.1 MiB
```
However, right now I in `buildDunePackage` I had to manually remove `cmt`/`cmti` files. I'm now working on adding another output `dev` in `buildDunePackage`, to achieve more granularity and retain the data for people who need that.

Do you have any thoughts on that approach?
