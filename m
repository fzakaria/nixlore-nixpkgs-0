From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib.types.addCheck is broken on types implementing substSubModules
Date: Wed, 18 Mar 2026 15:50:39 +0000
Message-ID: <498911.c4083617405@nixpkgs.nixlore.dev>
In-Reply-To: <498911@nixpkgs.nixlore.dev>
References: <498911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498911#issuecomment-4083617405
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But also note that we have merge.v2 now. It uses check as part of merging. Reintroducing check needs to happen in a way that merge.v2 would pick that up.

Shouldn't that be automatically taken care of by using a recursive call to `addCheck` itself? If `addCheck` as it is supports merge v2, which I assume it does.

Basically add this to the update attrset in `addCheck`:
```
substSubModules = x: let res = elemType.substSubModules x; in if isNull res then res else addCheck res check;
```
