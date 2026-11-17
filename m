From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writers.writeNu: check using nushell's nu-check built-in
Date: Tue, 17 Nov 2026 10:20:31 +0000
Message-ID: <526412.c6945236955@nixpkgs.nixlore.dev>
In-Reply-To: <526412@nixpkgs.nixlore.dev>
References: <526412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526412#issuecomment-6945236955
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Output is much better with latest version of nushell:

```
nix-repl> :b writers.writeNu "foo" "'invalid"
error: Cannot build '/nix/store/l26q1c7i98rqib9q95ypblsy71wwc4qj-foo.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/bcg9sk0dd15cz7nmghncvlxnnpdzcbkp-foo
       Last 23 log lines:
       > Error: nu::parser::unclosed_delimiter
       >
       >   × Unclosed delimiter.
       >    ╭─[$path:3:8]
       >  2 │
       >  3 │ 'invalid
       >    · ┬      ┬
       >    · │      ╰── expected `'` here
       >    · ╰── unclosed — opens here (need `'`)
       >    ╰────
       >   help: Add a matching `'` to close this delimiter, or check that an earlier
       >         closer closed the wrong block.
       >
       > Error: nu::shell::error
       >
       >   × Failed to parse content
       >    ╭─[/nix/store/hsx72cxv6zflgwmmcy5ggf564py4pzm2-nu-check-wrapper:3:19]
       >  2 │
       >  3 │ def main [path] { nu-check --debug $path }
       >    ·                   ────┬───
       >    ·                       ╰── Found : Unclosed delimiter.
       >    ╰────
       >
       For full logs, run:
         nix log /nix/store/l26q1c7i98rqib9q95ypblsy71wwc4qj-foo.drv
error: Cannot build '/nix/store/kccz20mbiza9ckpwlawaxmnk10lp6rr4-foo.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/hya2ka1a3ffcp2wbm9sip89ha26940vq-foo
[2 built (2 failed)]
nix-repl>
```
