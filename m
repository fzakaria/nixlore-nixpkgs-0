From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic: use -static-pie rather than -static
Date: Mon, 16 Mar 2026 13:58:42 +0000
Message-ID: <500172.c4067862626@nixpkgs.nixlore.dev>
In-Reply-To: <500172@nixpkgs.nixlore.dev>
References: <500172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500172#issuecomment-4067862626
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fairly confident on the distinct ordering/precedence thing for gcc static-pie. Haven't poked LLVM yet.  
With some empirical testing on gcc-unwrapped -###, I see these passed to the link command:

gcc -static-pie -shared => -shared  
gcc -shared -static-pie => -static -pie  
gcc -static -shared => -shared  
gcc -shared -static => -shared           

This is AFAICS due to [common.opt's](https://github.com/gcc-mirror/gcc/blob/4565290a96136837a48cb1ead202b19b1c6118fb/gcc/common.opt#L4002-L4003) definitions rather than the spec file.  
Due to the Negative(...) (direct or via a chain), we see last-one-wins/cancellation at the driver level.

static-pie + shared: static-pie applied, then shared Negative(static-pie) -> static-pie is negated, spec file never sees static-pie.  
shared + static-pie: shared applied, then static-pie Negative(pie) -> pie Negative(no-pie) -> no-pie Negative(shared) -> shared gets negated, spec file never sees shared.

https://github.com/gcc-mirror/gcc/blob/4565290a96136837a48cb1ead202b19b1c6118fb/gcc/common.opt#L3989-L3991

```
shared
Driver RejectNegative Negative(static-pie)
Create a shared library.
```

https://github.com/gcc-mirror/gcc/blob/4565290a96136837a48cb1ead202b19b1c6118fb/gcc/common.opt#L4002-L4003

```
static
Driver
```

https://github.com/gcc-mirror/gcc/blob/4565290a96136837a48cb1ead202b19b1c6118fb/gcc/common.opt#L4056-L4066

```
no-pie
Driver RejectNegative Negative(shared)
Don't create a dynamically linked position independent executable.

pie
Driver RejectNegative Negative(no-pie)
Create a dynamically linked position independent executable.

static-pie
Driver RejectNegative Negative(pie)
Create a static position independent executable.
```

static does not have a similar setup, so static and shared can both reach the spec file, and then the mechanism you described does matter and shared wins.
