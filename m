From: "BiggestGoos" <BiggestGoos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pam: add globalRules option
Date: Wed, 08 Jul 2026 09:50:51 +0000
Message-ID: <539011.c4913547340@nixpkgs.nixlore.dev>
In-Reply-To: <539011@nixpkgs.nixlore.dev>
References: <539011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539011#issuecomment-4913547340
X-GitHub-Login: BiggestGoos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the response! To address your points:

1.  Using `//` was a deliberate choice as I saw that as the option allowing for the most control. If a service wants to set a rule completely by itself then it just needs to set the rule. If it wants to simply use the global rule then it does nothing. If it wants to partially use the global rule but also wants to set something, e.g. a setting or the order, then it can simply do something like `config.security.pam.globalRules.auth.login // { settings = { ... }; }`. I feel like doing it this way allows for more control for each service.

2. This definitely might be true, I hadn't really considered it before. What I aimed to do was basically to implement some way to set rules that affect all services, with the smallest possible footprint while also not affecting how things worked before, and as far as I know in this regard, I found a solution. It definitely might not be **the** solution.

I assume that any changes in the magnitude of: change services to be composable, would kind of need to be a breaking change to the module. I understand that the "rules" system is experimental and subject to such changes but I simply don't know enough to be able to make such a change. As I said, I wanted to implement a way to set rules globally without affecting anything else.

My use-case for being able to set rules for all services is to create a system-wide lockout of all users except a previously defined one. I created an auth pam module that checks for a certain condition (I test if a certain lock-file exists) and if the condition is met then the module only authenticates a certain user. I didn't want to have to manually set certain services to use this module as I didn't want to miss anything.
