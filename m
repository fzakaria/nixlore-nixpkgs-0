From: "Acture" <Acture@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flang: init at 20.x
Date: Wed, 30 Jul 2025 15:26:25 +0000
Message-ID: <428306.c3136832787@nixpkgs.nixlore.dev>
In-Reply-To: <428306@nixpkgs.nixlore.dev>
References: <428306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428306#issuecomment-3136832787
X-GitHub-Login: Acture
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Yes, I think this is definitely something that should be reported and fixed upstream. We don't have to use libcxxStdenv for any other part of LLVM, so I'd be hesitant to override it here long term, when there's not any fundamental reason flang should be different.
> > 
> > 
> > Do you still have access to the failed build logs or environment? I couldn’t locate them in Actions. It's unclear to me why gcc was chosen as the default compiler and why headers not—any idea what triggered that?
> 
> https://logs.ofborg.org/?attempt_id=b7f494ca-e0da-4d58-9661-83897acfe17e&key=nixos%2Fnixpkgs.428306
> 
> GCC is the default compiler on Linux in Nixpkgs. I'm not sure what you mean by "why headers not".

Nevermind, that was a confusion on my end. The actual failure appears to be an OOM during `check-expression.cpp`, so I’ve added `big-parallel` to see if it builds successfully with stdenv and no toolchain override.
