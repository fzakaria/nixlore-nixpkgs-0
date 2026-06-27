From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openmpCheckPhaseHook: init
Date: Sat, 27 Jun 2026 08:06:25 +0000
Message-ID: <535725.c4816000076@nixpkgs.nixlore.dev>
In-Reply-To: <535725@nixpkgs.nixlore.dev>
References: <535725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535725#issuecomment-4816000076
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I understand the issue it causes for hydra, there was a good reason for us to have threqds set to 2 in the computational chemistry ecosystem: the subtle bugs OpenBLAS versions sometimes had in the past for specific kernels on some CPUs only manifested in parallel runs, while single threaded execution would be fine. But of course any real world execution of the program would use multi threading. Thus, in some cases setting checks to run single threaded may hide real bugs.

I'm not too happy with that change to all packages in chemistry ecosystem. What would be a good compromise to not overload hydra workers falsely but keep tests relevant?
