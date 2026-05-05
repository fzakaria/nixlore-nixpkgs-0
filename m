From: "Kitt3120" <Kitt3120@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davinci-resolve: segfaulting
Date: Tue, 05 May 2026 15:51:26 +0000
Message-ID: <448456.c4380877231@nixpkgs.nixlore.dev>
In-Reply-To: <448456@nixpkgs.nixlore.dev>
References: <448456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448456#issuecomment-4380877231
X-GitHub-Login: Kitt3120
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.freedesktop.org/mesa/mesa/-/work_items/14090
This got merged upstream, fixing crashes on setups using Rusticl as the OpenCL implementation instead of AMD's ROCm.

To give a bit of an insight, the problem was DaVinci Resolve shipping a library (libProResRAW.so) that exported functions of the C++ stdlib. This is not a good practice and can, as seen here, result in unwanted behaviour. AMD's ROCm does not react to this, while Rusticl did. Sadly, upon request, BlackMagic did not fix this, as I was using NixOS, while only Rocky Linux is supported. Fair on their side, but I am pretty sure that the problem can be replicated on Rocky. I just did not find the time to do so as of now. For now, Karol Herbst implemented a workaround in upstream Mesa so that (as far as I understood it) those C++ stdlib functions are not dynamically resolved anymore (which resulted in the wrong exported ones being used) and instead are linked statically now. Big thank you to Karol Herbst for this. ❤️ With this fix, DaVinci Resolve should work on ROCm and Rusticl.

As of now (current nixos-unstable on 549bd84d6279f9852cae6225e372cc67fb91a4c1), I can confirm ROCm still working without any workarounds, using current mesa (loading project, playback, and AI features) while Rusticl is still crashing ("Host 'Resolve' Killed. FusionScript Server [185061] Terminated" upon loading a project). I will give an update as soon as the mesa update hits nixos-unstable.

Edit: Yesterday we got a first report of a user running DaVinci on Rusticl with this. https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/41037#note_3454280

Edit: Can confirm that Davinci works with Rusticl now on Mesa 26.1.0! I am now unable to crash my Davinci using Rusticl or ROCm and playing around with AI features like smooth cut and magic mask.

I want to get some feedback from others, but I think this issue can be closed now.
