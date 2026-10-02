From: "ReStranger" <ReStranger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pi-coding-agent: build with bun
Date: Fri, 02 Oct 2026 10:16:01 +0000
Message-ID: <558575.c5950143145@nixpkgs.nixlore.dev>
In-Reply-To: <558575@nixpkgs.nixlore.dev>
References: <558575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558575#issuecomment-5950143145
X-GitHub-Login: ReStranger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Personally I'm against this as a user of Pi; the JS runtime Bun has the worst quality among existing implementations especially after the port to Rust. I've been following their progress and it resulted in pure disappointment.
> 
> They currently have 10,103 unsafe blocks in the code, most of which are blatantly unsound with no safe usage possible and has many [immediate UBs](https://github.com/oven-sh/bun/blob/468efacace06d28645b2f65d45212f0a370c34a2/src/jsc/VirtualMachine.rs#L964) sprinkled throughout the codebase (this one results in UB whenever it's called, I can find dozens more if you want).
> 
> Most importantly the maintainers behind Bun didn't demonstrate their ability to fix or improve the current situation; the count of unsound unsafe blocks in the project has not been decreasing since the initial port, and it's easy to tell that they don't know what is correct from their docs and publications. I can't trust such a program on my machine even if it's run by myself, and can't imagine how bad it can be for agents to execute code with it.
> 
> Thanks for your work, but please don't do this.

I agree with you regarding the state of Bun. However, I suggested it primarily because the Pi developers themselves use Bun for the build process. My goal is to ensure an experience close to the original. Therefore, in this case, I believe the choice of js environment is the developers' responsibility; maintainers simply need to reproduce the build within the nix environment
