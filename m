From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: expose makeMuslParsedPlatform
Date: Fri, 06 Mar 2026 23:04:54 +0000
Message-ID: <490520.c4014653329@nixpkgs.nixlore.dev>
In-Reply-To: <490520@nixpkgs.nixlore.dev>
References: <490520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490520#issuecomment-4014653329
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was hoping someone musl or pkgsStatic would merge but I guess I can do so

@philiptaron  i did try to review this, but set it down when i realized i couldn't recommend anything actionable. here's some thoughts for anyone who might want to improve this over time though:

this is what the existing abi types look like:
```nix
# lib.systems.parse.abis.gnueabihf
{
  _type = "abi";
  eabi = true;
  float = "hard";
  name = "gnueabihf";
}
# lib.systems.parse.abis.musleabihf
{
  _type = "abi";
  eabi = true;
  float = "hard";
  name = "musleabihf";
}
# lib.systems.parse.abis.musl
{
  _type = "abi";
  name = "musl";
}
```

i.e. lib/systems thinks of ABIs as having certain attributes: "what type of float: 'hard', or 'soft'"; "is it eabi, or not". if we add a `libc` attribute to every ABI, then we could implement mappings that are generic over libc (e.g. `mkAbi (myExistingAbi // { libc = "musl"; })`, or use `"gnu"` instead of `"musl"` to map the opposite way).

but then i went hunting through LLVM, to figure how _it_ thinks about ABIs. these are mostly just strings we carry for the purpose of populating compiler flags, after all. so how do compilers think about musl in the context of ABIs? i actually couldn't figure out whether the `gnu` in `gnueabihf` was referring to gnu _libc_ or a gnu _abi_ -- orthogonal to libc (e.g. used by other gnu projects like gnu hurd) -- or something else.
