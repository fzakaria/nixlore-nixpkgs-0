From: "juk0de" <juk0de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fastmcp-slim-3.2.4
Date: Wed, 22 Jul 2026 16:32:40 +0000
Message-ID: <541704.c5048782189@nixpkgs.nixlore.dev>
In-Reply-To: <541704@nixpkgs.nixlore.dev>
References: <541704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541704#issuecomment-5048782189
X-GitHub-Login: juk0de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I know where the error comes from: its the `mcp-nixos` package. I had the repo as an input in my `flake.nix`:
```
mcp-nixos = {                                                                                                                                                                                                                                                                                              
   url = "github:utensils/mcp-nixos";                                                                                                                                                                                                                                                                       
   inputs.nixpkgs.follows = "nixpkgs";                                                                                                                                                                                                                                                                      
};
```
That seems to somehow end up producing a weird mix between `fastmcp-slim-3.2.4` and `3.3.1`. The error went away after removing the input (and installing the package from `nixpkgs`, where it's also available now), so I did not debug this further.
