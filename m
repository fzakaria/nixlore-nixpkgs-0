From: "Shiven0504" <Shiven0504@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: gradle fetchDeps overriding url
Date: Sat, 21 Mar 2026 13:51:14 +0000
Message-ID: <501643.c4103381430@nixpkgs.nixlore.dev>
In-Reply-To: <501643@nixpkgs.nixlore.dev>
References: <501643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501643#issuecomment-4103381430
X-GitHub-Login: Shiven0504
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey @mio-19, thanks for reporting this! 

I've added a fix at #501947 that adds an `overrideDeps` parameter to `gradle.fetchDeps`. It's a simple function that receives the full dependency map (URL -> hash) and lets you modify it however you want before anything gets fetched.

 So for your case with the snapshot index that changes daily, you can try something like:
```
  mitmCache = gradle.fetchDeps {
    inherit (finalAttrs) pname;
    data = ./deps.json;
    overrideDeps = deps: removeAttrs deps [
      "https://whatever-repo.com/play-sdk/index/snapshot.gz"
    ];
  };
```
