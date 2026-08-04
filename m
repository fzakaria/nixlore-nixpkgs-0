From: "JasonWoof" <JasonWoof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rust-analyser: should export bin/rust-analyzer-proc-macro-srv
Date: Tue, 04 Aug 2026 21:01:37 +0000
Message-ID: <548257.c5184576497@nixpkgs.nixlore.dev>
In-Reply-To: <548257@nixpkgs.nixlore.dev>
References: <548257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548257#issuecomment-5184576497
X-GitHub-Login: JasonWoof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh dear, now I do have it in my path and I'm getting an error anyway. Also I'm sorry: it appears I didn't actually post my error message, which is this:

```
H #[wasm_bindgen]
  Diagnostics:
  1. wasm_bindgen: proc-macro not yet built [macro-error]
```

And even worse, today I'm getting this error message even though I _do_ have `rust-analyzer-proc-macro-srv` in my path.

I've done some more digging, and it appears to be because I was in a project that relies on a devShell that uses rust-overlay, and I was not running nvim inside that devShell.

I was running nvim outside because it didn't run inside, but now I realize that it only didn't run because the dev shell starts bash by default not `$SHELL` so I didn't have my aliases.

SOLUTION: run nvim inside the devShell

Thank you for your replies, sorry this wasn't actually a packaging bug!
