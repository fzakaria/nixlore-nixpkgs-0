From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] types.attrList: init
Date: Sun, 19 Apr 2026 10:02:30 +0000
Message-ID: <510698.c4275670326@nixpkgs.nixlore.dev>
In-Reply-To: <510698@nixpkgs.nixlore.dev>
References: <510698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510698#issuecomment-4275670326
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the expected behavior for mkForce would be something like:

```
x.a = "some value"
x.b = "value b"
x.a = lib.mkForce "new value"

x => [ { a = "new value" } { b = "value b"; } ] # not sure about order on this one 
```

```
x.a = "some value"
x.a = lib.mkForce "value a"
x.a = lib.mkForce "value b"

x => [ { a = "value a"; } { a = "value b"; } ]
```

```
x.b = "some value"
x = lib.mkForce [ { a = "new value"; } ]

x => [ { a = "new value"; } ]
```
