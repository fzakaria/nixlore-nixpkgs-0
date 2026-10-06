From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nixpkgs: Unclear semantics for `config.allowUnfreePredicate`
Date: Tue, 06 Oct 2026 19:32:55 +0000
Message-ID: <545644.c6023955439@nixpkgs.nixlore.dev>
In-Reply-To: <545644@nixpkgs.nixlore.dev>
References: <545644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545644#issuecomment-6023955439
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we move unfree over to problems you could do something like this, but that does not support a custom message only the predefined one, but currently it does not make use of problems so that something for the future.

```nix
{
  problems.matchers = [
    {
      kind = "unfree";
      handler = "warn";
    }
  ];
}
