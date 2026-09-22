From: "66-firebat" <66-firebat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs_22
Date: Tue, 22 Sep 2026 13:42:44 +0000
Message-ID: <565667.c5777617457@nixpkgs.nixlore.dev>
In-Reply-To: <565667@nixpkgs.nixlore.dev>
References: <565667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565667#issuecomment-5777617457
X-GitHub-Login: 66-firebat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I was wondering if the fix is as simple as building the `nodejs` with `hardeningDisable = [ "zerocallusedregs" ]`
> 
> Did you try that?

Hey @aduh95 , thanks so much for getting back to me. I did in fact try this. This had a MASSIVE cascading effect of influencing all the node-dependent applications. I saw the ffmpeg, blender, and other large applications were recompiling. I thought the build was going to finish in "nix-time" (meaning the build would complete at a reasonable rate), but when I had come back from running errands nearly 8 hours later, the build was still running, and so I canceled it. It seems that there is too much of a blast-radius to deal with a customized node package that effects so many other things in the nix ecosystem. If you have any other ideas, I'm all ears, but for now I think I will just pull the node source from github, recompile that to work with the deepseek-harness, and use it explicitly when I need to invoke deepseek...
