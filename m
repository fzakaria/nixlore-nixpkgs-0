From: "n-chernyak" <n-chernyak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rocqPackages.metarocq: Findlib error: coq-core.plugins.ltac not found
Date: Tue, 29 Sep 2026 20:31:53 +0000
Message-ID: <534541.c5898260479@nixpkgs.nixlore.dev>
In-Reply-To: <534541@nixpkgs.nixlore.dev>
References: <534541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534541#issuecomment-5898260479
X-GitHub-Login: n-chernyak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now, a workaround is : 
```nix
metarocq-patched = rocqPackages.metarocq.overrideAttrs (old: {
  propagatedBuildInputs = old.propagatedBuildInputs ++ [ rocqPackages.coq ];
});
```
An llm came up with this, and I am not confident enough in my understanding to propose a PR. Maybe this comment can make someone knowable angry enough to solve this.
