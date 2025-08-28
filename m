From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openobserve
Date: Thu, 28 Aug 2025 21:14:04 +0000
Message-ID: <429262.c3234957556@nixpkgs.nixlore.dev>
In-Reply-To: <429262@nixpkgs.nixlore.dev>
References: <429262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429262#issuecomment-3234957556
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the compiler errors I quoted are due to latest version of rust being used: e.g.

```
warning: unused `ControlFlow` that must be used
    --> src/service/search/sql.rs:2092:9
     |
2092 |         statement.visit(&mut track_total_hits_visitor);
     |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
     |
help: use `let _ = ...` to ignore the resulting value
     |
2092 |         let _ = statement.visit(&mut track_total_hits_visitor);
     |         +++++++
```

But ignoring a return value and must be used seems bad.

Maybe we should switch to 0.15.0-rc5 and see if that has the same problem?
