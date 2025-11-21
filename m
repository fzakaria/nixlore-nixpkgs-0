From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.{langchain,langgraph}-*: updates and build fixes
Date: Fri, 21 Nov 2025 17:50:20 +0000
Message-ID: <461021.rc2550539629@nixpkgs.nixlore.dev>
In-Reply-To: <461021.rc2549637442@nixpkgs.nixlore.dev>
References: <461021@nixpkgs.nixlore.dev> <461021.rc2549637442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461021#discussion_r2550539629
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8121,6 +8123,10 @@ self: super: with self; {
>  
>    langgraph-checkpoint = callPackage ../development/python-modules/langgraph-checkpoint { };
>  
> +  langgraph-checkpoint-mongodb =

Fair enough. When I built out the langchain/langgraph ecosystem, I thought they were likely to be picked up by end users only. But a surprisingly large cluster of packages depends on these now (so many that I have to partition carefully so I don't have to send everything to staging.) 

I actually worry that we're still shorting parts of the ecosystem that people want to use in their projects.

In this case, a 1.0-compatible mongodb adapter (finally!) means we'll probably see quick adoption.

(The clause you're citing was added four months ago, so the prevailing winds may be changing. @Pandapip1 any thoughts on whether to add two new packages that extend the ecosystem without known dependents yet?)
