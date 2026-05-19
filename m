From: "airone01" <airone01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ant: build from source
Date: Tue, 19 May 2026 09:24:37 +0000
Message-ID: <521111.c4486325662@nixpkgs.nixlore.dev>
In-Reply-To: <521111@nixpkgs.nixlore.dev>
References: <521111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521111#issuecomment-4486325662
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mio-19 Okay I think I got it, this means we would need for a "true" dep graph something like this right?

```mermaid
graph TD;
    oldAnt["Ancient Ant\n(pre-1.7)"]-->maven;
    maven["Maven\n(3.3.9?)"]-->junit4;
    junit4["JUnit\n(any(?) major 4)"]-->newAnt["Ant"];
    newAntSrc["Upstream Ant source\n(removing shipped JUnit)"]-->newAnt;
```

If that were to be the goal, would it be a good idea exposing the packages that are only used for bootstrapping (like the pre-1.7 ant)?

> You might want to create a new issue or a new pr for the ability to use dependencies built from source in nixpkgs's gradle build system.

~~I'll probably do that yes.~~ #521882

Sorry for yapping, and thank you for your time.
