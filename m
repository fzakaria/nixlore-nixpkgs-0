From: "ISibboI" <ISibboI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmake: SIGILL on x86_64
Date: Sat, 16 May 2026 09:08:20 +0000
Message-ID: <520396.c4466419048@nixpkgs.nixlore.dev>
In-Reply-To: <520396@nixpkgs.nixlore.dev>
References: <520396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520396#issuecomment-4466419048
X-GitHub-Login: ISibboI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I read your answer more carefully now. I think there is some misunderstanding, because the problem here is the SIGILL, and not the fact that there is no compiler available. If my CPU was supported by NixOS's cmake, then the output would be some error message, but not a SIGILL.

Just in case: do you know what CPU feature flags are? Here is some overview that I found via google: https://unix.stackexchange.com/questions/43539/what-do-the-flags-in-proc-cpuinfo-mean

Basically, there are many extensions to the x86 machine code. If a program is compiled while enabling some feature X, but then executed on a CPU without that feature, then the program will be aborted with SIGILL as soon as an instruction is encountered that is only available under feature X. This is what I believe is happening here, as my CPU is about 15 years old, and cmake is most likely compiled while expecting some features by default that my CPU does not have.
