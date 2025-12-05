From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] fetchDenoDeps: init
Date: Fri, 05 Dec 2025 16:04:32 +0000
Message-ID: <453904.c3617509154@nixpkgs.nixlore.dev>
In-Reply-To: <453904@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904#issuecomment-3617509154
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would highly recommend that any functions you create that have the structure of:
```nix
{
  some,
  args,
}:
 stdenv{NoCC}.mkDerivation
```
instead uses `lib.extendMkDerivation` so that they do not need to be changed to it later, and support fixed-point arguments in their initial versions.
