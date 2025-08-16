From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inkscape: SIGTRAP crash upon opening files (including 'new document')
Date: Sat, 16 Aug 2025 07:42:55 +0000
Message-ID: <429486.c3193475574@nixpkgs.nixlore.dev>
In-Reply-To: <429486@nixpkgs.nixlore.dev>
References: <429486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429486#issuecomment-3193475574
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good job on debugging this.

I am not sure the stack trace actually shows correct stack since the C++ exception was captured by the internal exception handler. So it might be actually https://gitlab.com/inkscape/inbox/-/issues/12173

Are you able to reproduce it with latest 1.4.x? If so, could you open an an issue upstream?

```nix
src = fetchFromGitLab {
    owner = "inkscape";
    repo = "inkscape";
    rev = "4b73df015e6327c9b284a4245afbb9a4c87ebb2a";
    fetchSubmodules = true;
    hash = "sha256-ivur3TJjT2hnmqxyQZBDj0gZ3Eyswp1MBv3io+DXM34=";
  };
```
